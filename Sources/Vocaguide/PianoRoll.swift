import SwiftUI
import VocaguideCore

/// Laid out like Live's MIDI editor: one row for every half step, with drums in their own rows.
/// Busy examples get wider beats and scroll sideways, so every note has room for its name.
struct PianoRoll: View {
  let example: Example
  let startedAt: Date?
  /// Notes still to be earned, drawn faintly.
  var missing: [Note] = []
  /// Compact rolls show only the shape, without names.
  var isCompact = false

  private var row: Double { isCompact ? 4 : 12 }
  private var gutter: Double { isCompact ? 0 : 34 }
  private var chordLane: Double { isCompact || example.chords.isEmpty ? 0 : 20 }
  private var allNotes: [Note] { example.notes + missing }
  private var pitches: ClosedRange<Int>? {
    let used = allNotes.filter { $0.part != .drums }.map(\.pitch)
    guard let low = used.min(), let high = used.max() else { return nil }
    return (low - 1)...(high + 1)
  }
  private var drumRows: [Int] {
    Set(allNotes.filter { $0.part == .drums }.map(\.pitch)).sorted(by: >)
  }
  private var pitchHeight: Double { Double(pitches?.count ?? 0) * row }
  private var drumTop: Double { chordLane + pitchHeight + (pitches == nil ? 0 : row / 2) }
  private var height: Double {
    drumRows.isEmpty ? chordLane + pitchHeight : drumTop + Double(drumRows.count) * row
  }

  /// The narrowest beat that still fits a name in the shortest note, down to a sixth of a beat.
  private var beatWidth: Double {
    let shortest = allNotes.filter { $0.part != .drums }.map(\.length).min() ?? 1
    return isCompact ? 0 : 13 / max(shortest, 1.0 / 6)
  }

  var body: some View {
    HStack(spacing: 0) {
      if !isCompact {
        Canvas { context, size in drawKeys(in: context, size: size) }.frame(width: gutter)
      }
      GeometryReader { frame in
        let width = max(frame.size.width, beatWidth * example.beats)
        ScrollViewReader { reader in
          ScrollView(.horizontal, showsIndicators: width > frame.size.width) {
            notes.frame(width: width, height: height).background(alignment: .leading) { bars }
          }
          .scrollDisabled(width <= frame.size.width)
          .task(id: startedAt) { await follow(reader) }
        }
      }
    }
    .frame(height: height)
    .background(Theme.background, in: RoundedRectangle(cornerRadius: 6))
    .clipShape(RoundedRectangle(cornerRadius: 6))
    .accessibilityElement()
    .accessibilityLabel("Notes for \(example.title). \(example.caption)")
  }

  private var notes: some View {
    TimelineView(.animation(paused: startedAt == nil)) { timeline in
      Canvas { context, size in
        drawRows(in: context, size: size)
        drawGrid(in: context, size: size)
        drawChords(in: context, size: size)
        for note in missing { draw(note, opacity: 0.12, in: context, size: size) }
        for note in example.notes { draw(note, opacity: 1, in: context, size: size) }
        if let startedAt {
          context.fill(
            Path(
              CGRect(
                x: x(beat(at: timeline.date, since: startedAt), size), y: 0, width: 2,
                height: size.height)),
            with: .color(Theme.text))
        }
      }
    }
  }

  /// Invisible marks to scroll to, one for each bar.
  private var bars: some View {
    HStack(spacing: 0) {
      ForEach(0..<max(1, Int((example.beats / 4).rounded(.up))), id: \.self) { bar in
        Color.clear.id(bar)
      }
    }
  }

  private func beat(at date: Date, since start: Date) -> Double {
    (date.timeIntervalSince(start) * example.tempo / 60)
      .truncatingRemainder(dividingBy: example.beats)
  }

  /// Keeps the bar that is playing in view.
  private func follow(_ reader: ScrollViewProxy) async {
    guard let startedAt, !isCompact else { return }
    while !Task.isCancelled {
      let beat = max(0, beat(at: .now, since: startedAt))
      withAnimation(.easeOut(duration: 0.2)) { reader.scrollTo(Int(beat / 4), anchor: .leading) }
      let wait = (4 - beat.truncatingRemainder(dividingBy: 4)) * 60 / example.tempo
      try? await Task.sleep(for: .seconds(wait + 0.01))
    }
  }

  private func x(_ beat: Double, _ size: CGSize) -> Double {
    size.width * beat / example.beats
  }

  private func y(_ note: Note) -> Double? {
    if note.part == .drums {
      return drumRows.firstIndex(of: note.pitch).map { drumTop + Double($0) * row }
    }
    return pitches.map { chordLane + Double($0.upperBound - note.pitch) * row }
  }

  private func drawRows(in context: GraphicsContext, size: CGSize) {
    guard let pitches else { return }
    for pitch in pitches {
      let top = chordLane + Double(pitches.upperBound - pitch) * row
      if isBlack(pitch) {
        context.fill(
          Path(CGRect(x: 0, y: top, width: size.width, height: row)),
          with: .color(.black.opacity(0.22)))
      }
      if pitch % 12 == 0 {
        context.fill(
          Path(CGRect(x: 0, y: top + row, width: size.width, height: 0.5)),
          with: .color(Theme.line))
      }
    }
  }

  private func isBlack(_ pitch: Int) -> Bool { [1, 3, 6, 8, 10].contains(pitch % 12) }

  private func drawKeys(in context: GraphicsContext, size: CGSize) {
    let used = Set(allNotes.filter { $0.part != .drums }.map(\.pitch))
    if let pitches {
      for pitch in pitches {
        let top = chordLane + Double(pitches.upperBound - pitch) * row
        context.fill(
          Path(CGRect(x: 0, y: top + 0.5, width: gutter - 3, height: row - 1)),
          with: .color(isBlack(pitch) ? Color(white: 0.2) : Color(white: 0.8)))
        if used.contains(pitch) || pitch % 12 == 0 {
          context.draw(
            Text(liveNoteName(pitch)).font(.system(size: 9, weight: .medium))
              .foregroundStyle(isBlack(pitch) ? Color(white: 0.9) : Color(white: 0.1)),
            at: CGPoint(x: gutter - 6, y: top + row / 2), anchor: .trailing)
        }
      }
    }
    for (index, pitch) in drumRows.enumerated() {
      context.draw(
        Text(drumName(pitch)).font(.system(size: 9)).foregroundStyle(Theme.quiet),
        at: CGPoint(x: gutter - 6, y: drumTop + (Double(index) + 0.5) * row), anchor: .trailing)
    }
  }

  private func drawGrid(in context: GraphicsContext, size: CGSize) {
    for beat in 0..<Int(example.beats) {
      context.fill(
        Path(CGRect(x: x(Double(beat), size), y: 0, width: 1, height: size.height)),
        with: .color(Theme.line.opacity(beat % 4 == 0 ? 1 : 0.45)))
    }
  }

  /// Chords repeat until the example ends, because some examples play their loop twice.
  private func drawChords(in context: GraphicsContext, size: CGSize) {
    guard chordLane > 0 else { return }
    var beat = 0.0
    var index = 0
    while beat < example.beats {
      let chord = example.chords[index % example.chords.count]
      let width = x(beat + chord.beats, size) - x(beat, size) - 6
      let label = context.resolve(
        Text(chord.name).font(.system(size: 11, weight: .semibold)).foregroundStyle(Theme.text))
      let natural = label.measure(in: size)
      let scale = min(1, width / natural.width)
      var scaled = context
      scaled.translateBy(x: x(beat, size) + 4, y: chordLane / 2)
      scaled.scaleBy(x: scale, y: scale)
      scaled.draw(label, at: .zero, anchor: .leading)
      beat += chord.beats
      index += 1
    }
  }

  private func draw(_ note: Note, opacity: Double, in context: GraphicsContext, size: CGSize) {
    guard let top = y(note) else { return }
    let left = x(note.beat, size)
    let box = CGRect(
      x: left + 1, y: top + 0.5, width: max(2, x(note.end, size) - left - 1.5), height: row - 1)
    context.fill(
      Path(roundedRect: box, cornerRadius: isCompact ? 1 : 2),
      with: .color(Theme.color(for: note.part).opacity(opacity)))
    guard !isCompact, note.part != .drums else { return }
    let name = liveNoteName(note.pitch)
    guard box.width >= 11 else {
      // Too short to write on, so the name goes right after the note.
      context.draw(
        Text(String(name.dropLast())).font(.system(size: 9, weight: .semibold))
          .foregroundStyle(Theme.color(for: note.part).opacity(opacity)),
        at: CGPoint(x: box.maxX + 1, y: box.midY), anchor: .leading)
      return
    }
    // Short notes drop the octave, then shrink, so every note keeps its name.
    let short = String(name.dropLast())
    for (text, margin) in [(name, 3.0), (short, 2), (short, 0.5)] {
      let label = context.resolve(
        Text(text).font(.system(size: 9, weight: .semibold)).foregroundStyle(Theme.background))
      let scale = min(1, (box.width - margin * 2) / label.measure(in: size).width)
      guard scale == 1 || margin == 0.5 else { continue }
      var scaled = context
      scaled.translateBy(x: box.minX + margin, y: box.midY)
      scaled.scaleBy(x: scale, y: scale)
      scaled.draw(label, at: .zero, anchor: .leading)
      return
    }
  }

  private func drumName(_ pitch: Int) -> String {
    switch pitch {
    case DrumPitch.kick: "Kick"
    case DrumPitch.snare: "Snare"
    default: "Hat"
    }
  }
}
