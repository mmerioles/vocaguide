import Foundation
import Testing

@testable import VocabuildCore

@Test func lessonsLinkOnlyToThingsThatExist() {
  #expect(Set(allLessons.map(\.id)).count == allLessons.count)
  for lesson in allLessons {
    #expect(lesson.question.options.indices.contains(lesson.question.answer), "\(lesson.id)")
    #expect(Set(lesson.question.options).count == 3, "\(lesson.id)")
    for id in lesson.exampleIDs { #expect(findExample(id) != nil, "\(lesson.id): \(id)") }
  }
  for id in artists.flatMap(\.studyLessonIDs) + traits.map(\.lessonID) {
    #expect(lesson(id) != nil, "\(id)")
  }
  for id in traits.compactMap(\.exampleID) { #expect(Examples.find(id) != nil, "\(id)") }
}

@Test func everyClaimAboutAnArtistHasASource() {
  for lesson in allLessons {
    if let heard = lesson.heard { #expect(!heard.sources.isEmpty, "\(lesson.id)") }
  }
}

@Test func lessonsStayBiteSized() {
  for lesson in allLessons {
    #expect(lesson.idea.split(separator: " ").count <= 50, "\(lesson.id)")
    #expect(lesson.tryIt.text.split(separator: " ").count <= 20, "\(lesson.id)")
  }
}

@Test func examplesStayInsideTheirLength() {
  for example in Examples.all {
    #expect(!example.notes.isEmpty)
    for note in example.notes {
      #expect(note.beat >= 0 && note.end <= example.beats + 0.001, "\(example.id) at \(note.beat)")
      #expect(note.length > 0 && (0...127).contains(note.pitch))
    }
  }
}

@Test func theSharedTriadIsInsideTheAlteredChord() {
  let triad = Set([55, 59, 63].map { $0 % 12 })
  let altered = Set((Chords.alteredG.keys + [Chords.alteredG.bass]).map { $0 % 12 })
  #expect(triad.isSubset(of: altered))
}

@Test func brightLoopKeepsEachShapeForTwoChords() throws {
  let chords = try #require(Examples.find("bright")).chords
  #expect(chords[0].keys == chords[1].keys)
  #expect(chords[2].keys == chords[3].keys)
  #expect(Set(chords.map(\.bass)).count == 4)
}

@Test func swingMovesOnlyOffbeatSixteenths() {
  let straight = drums("xxxx", pitch: 42)
  #expect(swing(straight).map(\.beat) == [0, 1.0 / 3, 0.5, 0.5 + 1.0 / 3])
  #expect(swing(straight).map(\.velocity) == straight.map(\.velocity))
}

@Test func bassNeverStartsWithTheKick() throws {
  let notes = try #require(Examples.find("dodge")).notes
  let kicks = Set(notes.filter { $0.pitch == DrumPitch.kick && $0.part == .drums }.map(\.beat))
  let bass = Set(notes.filter { $0.part == .bass }.map(\.beat))
  #expect(kicks.isDisjoint(with: bass))
}

@Test func midiFileHasOneTrackPerPartPlusTempo() throws {
  let example = try #require(Examples.find("hook"))
  let data = midiFile(for: example)
  #expect(data.prefix(4) == Data("MThd".utf8))
  #expect(data[11] == 4)
  #expect(data.range(of: Data([0xFF, 0x51, 0x03, 0x07, 0xA1, 0x20])) != nil)
}

@Test func midiLengthsUseSevenBitGroups() {
  #expect(variableLength(0) == [0])
  #expect(variableLength(128) == [0x81, 0])
  #expect(variableLength(480) == [0x83, 0x60])
}

@Test func renderedSoundIsAudibleAndNeverClips() {
  for example in Examples.all {
    let peak = render(example, sampleRate: 8_000).map(abs).max() ?? 0
    #expect(peak > 0.5 && peak <= 0.81, "\(example.id): \(peak)")
  }
}

@Test func liveNamesMiddleCAsC3() {
  #expect(liveNoteName(60) == "C3")
  #expect(liveNoteName(39) == "E♭1")
}

@Test func finishingALessonMovesToTheNextOne() {
  var progress = LessonProgress()
  let first = allLessons[0]
  progress.finishedLessons.insert(first.id)
  #expect(progress.isDone(first))
  #expect(progress.nextLesson(in: allLessons)?.id == allLessons[1].id)
}

@Test func progressSurvivesSavingAndADamagedFileIsReported() throws {
  let folder = FileManager.default.temporaryDirectory.appending(path: UUID().uuidString)
  defer { try? FileManager.default.removeItem(at: folder) }
  let file = folder.appending(path: "progress.json")
  #expect(try loadProgress(from: file) == LessonProgress())
  var progress = LessonProgress()
  progress.finishedLessons = ["night"]
  try saveProgress(progress, to: file)
  #expect(try loadProgress(from: file) == progress)
  try Data("broken".utf8).write(to: file)
  #expect(throws: (any Error).self) { try loadProgress(from: file) }
}
