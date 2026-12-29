public struct StudyCard: Equatable, Sendable {
  public let lessonID: String
  /// A new card teaches first. A review goes straight to the question.
  public let teaches: Bool
}

/// The cards for one sitting. A missed card returns at the end.
public struct StudySession: Equatable, Sendable {
  public private(set) var cards: [StudyCard]
  public private(set) var answered = 0
  public private(set) var turn = 0

  public init(lessons: [Lesson], progress: LessonProgress) {
    cards = lessons.map { StudyCard(lessonID: $0.id, teaches: !progress.isDone($0)) }
  }

  /// Opens one lesson from the list, always with its explanation.
  public init(lesson: Lesson) {
    cards = [StudyCard(lessonID: lesson.id, teaches: true)]
  }

  public var fraction: Double {
    let total = answered + cards.count
    return total == 0 ? 1 : Double(answered) / Double(total)
  }

  public mutating func next(wasRight: Bool) {
    guard !cards.isEmpty else { return }
    let card = cards.removeFirst()
    turn += 1
    if wasRight {
      answered += 1
    } else {
      cards.append(StudyCard(lessonID: card.lessonID, teaches: false))
    }
  }
}

public func dueLessons(_ progress: LessonProgress, on day: Int, in lessons: [Lesson] = allLessons)
  -> [Lesson]
{
  lessons.filter { progress.isDue($0, on: day) }
}

/// New lessons still to come today, in teaching order.
public func newLessons(
  _ progress: LessonProgress, on day: Int, perDay: Int, in lessons: [Lesson] = allLessons
) -> [Lesson] {
  let left = max(0, perDay - progress.learnedCount(on: day))
  return Array(lessons.filter { !progress.isDone($0) }.prefix(left))
}
