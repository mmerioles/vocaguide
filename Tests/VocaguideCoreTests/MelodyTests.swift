import Testing

@testable import VocaguideCore

private let progressions =
  (loops.map(\.example) + Examples.all + conceptExamples
  + Artist.allCases.flatMap(\.songs).flatMap(\.sections))
  .filter { !$0.chords.isEmpty }

@Test func everyProgressionCanHaveAMelody() {
  for example in progressions {
    let lead = example.melody(true).notes.filter { $0.part == .lead }.sorted { $0.beat < $1.beat }
    #expect(lead.count >= 3, "\(example.id)")
    #expect(lead.allSatisfy { $0.beat >= 0 && $0.length > 0 && $0.end <= example.beats + 0.001 })
    for (first, second) in zip(lead, lead.dropFirst()) {
      #expect(first.end <= second.beat + 0.001, "\(example.id) overlaps at \(second.beat)")
      #expect(abs(first.pitch - second.pitch) <= 7, "\(example.id) leaps at \(second.beat)")
    }
  }
}

@Test func writtenMelodiesUseNotesFromTheirChord() {
  for example in progressions where !example.hasMelody {
    let cycle = example.chords.reduce(0) { $0 + $1.beats }
    for note in example.melody(true).notes where note.part == .lead {
      var beat = note.beat.truncatingRemainder(dividingBy: cycle)
      let chord = example.chords.first { chord in
        defer { beat -= chord.beats }
        return beat < chord.beats
      }
      let tones = Set(((chord?.keys ?? []) + [chord?.bass ?? 0]).map { $0 % 12 })
      #expect(tones.contains(note.pitch % 12), "\(example.id) at \(note.beat)")
    }
  }
}

@Test func turningTheMelodyOffChangesNothingElse() {
  for example in progressions {
    let backing = example.notes.filter { $0.part != .lead }
    #expect(example.melody(false).notes == backing)
    #expect(example.melody(true).notes.filter { $0.part != .lead } == backing)
    #expect(example.melody(true).notes == example.melody(true).notes)
  }
}
