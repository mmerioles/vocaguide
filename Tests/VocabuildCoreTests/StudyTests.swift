import Foundation
import Testing

@testable import VocabuildCore

private let first = allLessons[0]

@Test func rightAnswersSpreadReviewsOut() {
  var progress = LessonProgress()
  var day = 100
  for gap in LessonProgress.gaps + [60] {
    progress.answer(first, isRight: true, on: day)
    #expect(progress.reviews[first.id]?.due == day + gap)
    #expect(!progress.isDue(first, on: day + gap - 1))
    day += gap
    #expect(progress.isDue(first, on: day))
  }
}

@Test func aMissedReviewStaysDueThenReturnsTomorrow() {
  var progress = LessonProgress()
  progress.answer(first, isRight: true, on: 1)
  progress.answer(first, isRight: true, on: 2)
  progress.answer(first, isRight: false, on: 5)
  #expect(progress.isDue(first, on: 5))
  progress.answer(first, isRight: true, on: 5)
  #expect(progress.reviews[first.id]?.due == 6)
}

@Test func rereadingEarlyDoesNotChangeTheSchedule() {
  var progress = LessonProgress()
  progress.answer(first, isRight: true, on: 1)
  let before = progress.reviews
  progress.answer(first, isRight: false, on: 1)
  #expect(progress.reviews == before)
}

@Test func missingANewLessonDoesNotCountAsLearned() {
  var progress = LessonProgress()
  progress.answer(first, isRight: false, on: 1)
  #expect(!progress.isDone(first))
  #expect(progress.practiceDays == [1])
}

@Test func newLessonsStopAtTheDailyLimit() {
  var progress = LessonProgress()
  #expect(newLessons(progress, on: 1, perDay: 2).map(\.id) == allLessons.prefix(2).map(\.id))
  progress.answer(first, isRight: true, on: 1)
  #expect(newLessons(progress, on: 1, perDay: 2).map(\.id) == [allLessons[1].id])
  #expect(newLessons(progress, on: 2, perDay: 2).count == 2)
}

@Test func aSessionRepeatsMissedCardsUntilTheyAreRight() {
  var session = StudySession(lessons: Array(allLessons.prefix(2)), progress: LessonProgress())
  session.next(wasRight: false)
  session.next(wasRight: true)
  #expect(session.cards == [StudyCard(lessonID: first.id, teaches: false)])
  #expect(session.fraction == 0.5)
  session.next(wasRight: true)
  #expect(session.cards.isEmpty && session.fraction == 1)
}
