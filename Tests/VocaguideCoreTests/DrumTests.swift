import Testing

@testable import VocaguideCore

private let progressions =
  (loops.map(\.example) + Examples.all + conceptExamples
  + Artist.allCases.flatMap(\.songs).flatMap(\.sections))
  .filter { !$0.chords.isEmpty && !$0.hasDrums }

@Test func addingDrumsChangesNothingElse() {
  for example in progressions {
    let result = example.addingDrums()
    let beat = result.notes.filter { $0.part == .drums }
    #expect(result.id == example.id)
    #expect(result.notes.filter { $0.part != .drums } == example.notes)
    #expect(Set(beat.map(\.pitch)) == [DrumPitch.kick, DrumPitch.snare, DrumPitch.hat])
    #expect(beat.allSatisfy { $0.beat >= 0 && $0.end <= example.beats }, "\(example.id)")
  }
}

@Test func drumsKeepTheBackbeat() throws {
  let example = try #require(progressions.first).addingDrums()
  let snares = example.notes.filter { $0.pitch == DrumPitch.snare && $0.part == .drums }
  #expect(snares.prefix(2).map(\.beat) == [1, 3])
}
