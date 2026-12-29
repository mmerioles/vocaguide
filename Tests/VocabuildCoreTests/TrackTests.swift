import Testing

@testable import VocabuildCore

@Test func everyLessonAddsOnePieceToTheTrack() {
  #expect(trackPieces.count == allLessons.count)
  var progress = LessonProgress()
  var count = 0
  for lesson in allLessons {
    progress.answer(lesson, isRight: true, on: 1)
    let notes = track(for: progress).notes
    #expect(notes.count > count, "\(lesson.id)")
    #expect(notes.allSatisfy { $0.beat >= 0 && $0.end <= 16 })
    count = notes.count
  }
  #expect(count == trackNotes.count)
}

@Test func eachStageAddsItsOwnLayer() {
  let names = curriculum.map { stage in
    stage.lessons.compactMap { trackPiece(for: $0)?.notes.first?.part }
  }
  #expect(names.map { Set($0).count } == [1, 1, 1, 1, 1, 1])
  #expect(names.compactMap(\.first) == [.keys, .bass, .drums, .lead, .lead, .lead])
}

@Test func everyLessonHasAChimeThatFits() throws {
  for lesson in allLessons {
    let chime = try #require(chime(for: lesson))
    #expect(chime.notes.allSatisfy { $0.end <= chime.beats })
  }
}
