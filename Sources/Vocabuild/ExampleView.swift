import SwiftUI
import VocabuildCore

struct ExampleView: View {
  let example: Example
  var evidence: Evidence?
  @Environment(Player.self) private var player
  @State private var problem: String?

  private var isPlaying: Bool { player.playingID == example.id }

  var body: some View {
    @Bindable var player = player
    Panel {
      HStack(alignment: .top) {
        VStack(alignment: .leading, spacing: 4) {
          Text(example.title).font(.headline)
          Text(example.caption).foregroundStyle(Theme.quiet)
          if let evidence { EvidenceLabel(evidence: evidence) }
        }
        Spacer()
        Text("\(Int(example.tempo)) BPM").foregroundStyle(Theme.quiet).monospacedDigit()
      }
      PianoRoll(example: example, startedAt: isPlaying ? player.startedAt : nil)
        .frame(height: 150)
      if !example.chords.isEmpty { ChordStrip(chords: example.chords) }
      HStack(spacing: 14) {
        Button {
          player.toggle(example)
        } label: {
          Label(isPlaying ? "Stop" : "Play", systemImage: isPlaying ? "stop.fill" : "play.fill")
            .frame(width: 70)
        }
        .buttonStyle(.borderedProminent)
        Toggle("Loop", isOn: $player.isLooping).toggleStyle(.checkbox).disabled(isPlaying)
        Spacer()
        SaveMIDIButton(title: "Save MIDI…", example: example, problem: $problem)
      }
      if let message = problem ?? player.problem {
        Text(message).foregroundStyle(Theme.warning)
      }
    }
  }
}

struct SaveMIDIButton: View {
  let title: String
  let example: Example
  @Binding var problem: String?

  var body: some View {
    Button(title, systemImage: "square.and.arrow.down", action: save)
      .help("Save a MIDI file with one track per part, ready to drag into Live")
  }

  private func save() {
    let panel = NSSavePanel()
    panel.allowedContentTypes = [.midi]
    panel.nameFieldStringValue = "Vocabuild \(example.id).mid"
    guard panel.runModal() == .OK, let url = panel.url else { return }
    do {
      try midiFile(for: example).write(to: url)
      problem = nil
      NSWorkspace.shared.activateFileViewerSelecting([url])
    } catch {
      problem = "The MIDI file could not be saved. \(error.localizedDescription)"
    }
  }
}

struct ChordStrip: View {
  let chords: [Chord]

  private var columns: [GridItem] {
    let count = chords.count > 5 ? 4 : chords.count
    return Array(repeating: GridItem(.flexible(), spacing: 8, alignment: .topLeading), count: count)
  }

  var body: some View {
    LazyVGrid(columns: columns, alignment: .leading, spacing: 10) {
      ForEach(Array(chords.enumerated()), id: \.offset) { _, chord in
        VStack(alignment: .leading, spacing: 3) {
          Text(chord.name).fontWeight(.semibold)
          Text(chord.keys.map(liveNoteName).joined(separator: " ")).foregroundStyle(Theme.quiet)
          Text("Bass \(liveNoteName(chord.bass))").foregroundStyle(Theme.quiet)
        }
        .font(.caption)
        .frame(maxWidth: .infinity, alignment: .leading)
      }
    }
  }
}

struct PianoRoll: View {
  let example: Example
  let startedAt: Date?
  /// Notes still to be earned, drawn faintly.
  var missing: [Note] = []

  var body: some View {
    TimelineView(.animation(paused: startedAt == nil)) { timeline in
      Canvas { context, size in
        drawBeats(in: context, size: size)
        drawNotes(in: context, size: size)
        if let startedAt {
          let beats = timeline.date.timeIntervalSince(startedAt) * example.tempo / 60
          let position = beats.truncatingRemainder(dividingBy: example.beats) / example.beats
          context.fill(
            Path(CGRect(x: size.width * position, y: 0, width: 2, height: size.height)),
            with: .color(Theme.text))
        }
      }
    }
    .background(Theme.background, in: RoundedRectangle(cornerRadius: 6))
    .accessibilityElement()
    .accessibilityLabel("Notes for \(example.title). \(example.caption)")
  }

  private func drawBeats(in context: GraphicsContext, size: CGSize) {
    for beat in 0..<Int(example.beats) {
      let x = size.width * Double(beat) / example.beats
      context.fill(
        Path(CGRect(x: x, y: 0, width: 1, height: size.height)),
        with: .color(Theme.line.opacity(beat % 4 == 0 ? 1 : 0.4)))
    }
  }

  private func drawNotes(in context: GraphicsContext, size: CGSize) {
    // Rows show only pitches in use, so drums and melody both stay readable.
    let rows = Array(Set((example.notes + missing).map(\.pitch))).sorted(by: >)
    let height = min(14, (size.height - 12) / Double(rows.count))
    let top = (size.height - height * Double(rows.count)) / 2
    for (note, opacity) in missing.map({ ($0, 0.1) }) + example.notes.map({ ($0, 1.0) }) {
      guard let row = rows.firstIndex(of: note.pitch) else { continue }
      let box = CGRect(
        x: size.width * note.beat / example.beats + 1, y: top + height * Double(row) + 1,
        width: max(3, size.width * note.length / example.beats - 2), height: max(2, height - 2))
      context.fill(
        Path(roundedRect: box, cornerRadius: 2),
        with: .color(Theme.color(for: note.part).opacity(opacity)))
    }
  }
}
