extension Example {
  public var hasMelody: Bool { notes.contains { $0.part == .lead } }

  /// The same example with its melody added or taken away. The id stays, so playback can follow.
  public func melody(_ isOn: Bool) -> Example {
    let backing = notes.filter { $0.part != .lead }
    let lead = !isOn ? [] : hasMelody ? notes.filter { $0.part == .lead } : writeMelody(for: self)
    return Example(
      id: id, title: title, caption: caption, tempo: tempo, beats: beats, chords: chords,
      notes: backing + lead)
  }
}

private typealias Rhythm = [(beat: Double, length: Double)]

private let rhythms: [Rhythm] = [
  [(0, 0.5), (0.5, 0.5), (1, 0.5), (1.5, 1), (3, 0.5), (3.5, 0.5)],
  [(0.5, 0.5), (1, 0.5), (1.5, 0.5), (2, 1), (3, 0.75)],
  [(0, 0.75), (0.75, 0.75), (1.5, 0.5), (2, 0.5), (2.5, 1)],
  [(0, 0.25), (0.25, 0.25), (0.5, 0.5), (1, 0.5), (1.5, 0.5), (2, 1.5)],
]
private let ending: Rhythm = [(0, 0.5), (0.5, 0.5), (1, 0.5), (1.5, 2)]

/// Writes a small tune from the notes of each chord: repeated notes, short moves, one arch.
/// The same example always gets the same tune.
private func writeMelody(for example: Example) -> [Note] {
  guard !example.chords.isEmpty else { return [] }
  var timeline: [(start: Double, end: Double, chord: Chord)] = []
  var start = 0.0
  while start < example.beats {
    let chord = example.chords[timeline.count % example.chords.count]
    timeline.append((start, min(start + chord.beats, example.beats), chord))
    start += chord.beats
  }

  let seed = example.id.unicodeScalars.reduce(0) { $0 + Int($1.value) }
  let main = rhythms[seed % rhythms.count]
  let answer = rhythms[(seed / rhythms.count + 1 + seed % rhythms.count) % rhythms.count]
  let heights = [74, 77, 79, 74]
  var previous = 74
  var notes: [Note] = []
  for bar in 0..<Int((example.beats / 4).rounded(.up)) {
    let rhythm = [main, answer, main, ending][bar % 4]
    for (index, hit) in rhythm.enumerated() {
      let beat = Double(bar) * 4 + hit.beat
      guard let span = timeline.first(where: { $0.start <= beat && beat < $0.end }) else {
        continue
      }
      let tones = Set((span.chord.keys + [span.chord.bass]).map { $0 % 12 })
      let choices = (70...82).filter { tones.contains($0 % 12) }
      let repeats = index % 3 == 1 && choices.contains(previous)
      let target = heights[bar % 4] + (index % 2 == 0 ? 0 : -2)
      let pitch =
        repeats
        ? previous
        : choices.min { cost($0, previous, target) < cost($1, previous, target) } ?? previous
      let length = min(hit.length, span.end - beat)
      notes.append(Note(.lead, beat: beat, length: length, pitch: pitch))
      previous = pitch
    }
  }
  return notes
}

private func cost(_ pitch: Int, _ previous: Int, _ target: Int) -> Int {
  abs(pitch - previous) * 3 + abs(pitch - target) * 2 + (pitch == previous ? 4 : 0)
}
