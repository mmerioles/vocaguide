import Foundation

/// When a finished lesson should come back. Days are whole numbers so the clock never matters.
public struct Review: Codable, Equatable, Sendable {
  public var step: Int
  public var due: Int
  public var learned: Int
}

public struct LessonProgress: Codable, Equatable, Sendable {
  /// Days until the next review after each right answer in a row.
  public static let gaps = [1, 3, 7, 14, 30, 60]

  public var reviews: [String: Review] = [:]
  /// How many cards were answered on each day.
  public var answers: [Int: Int] = [:]

  public init() {}

  public func isDone(_ lesson: Lesson) -> Bool { reviews[lesson.id] != nil }

  public func isDue(_ lesson: Lesson, on day: Int) -> Bool {
    reviews[lesson.id].map { $0.due <= day } ?? false
  }

  public func learnedCount(on day: Int) -> Int {
    reviews.values.filter { $0.learned == day }.count
  }

  /// A right answer moves a lesson further away. A wrong one brings it back to the start.
  public mutating func answer(_ lesson: Lesson, isRight: Bool, on day: Int) {
    answers[day, default: 0] += 1
    guard var review = reviews[lesson.id] else {
      if isRight { reviews[lesson.id] = Review(step: 0, due: day + Self.gaps[0], learned: day) }
      return
    }
    guard review.due <= day else { return }
    review.step = isRight ? min(review.step + 1, Self.gaps.count - 1) : -1
    review.due = isRight ? day + Self.gaps[review.step] : day
    reviews[lesson.id] = review
  }
}

public func dayNumber(_ date: Date = .now, calendar: Calendar = .current) -> Int {
  guard let day = calendar.ordinality(of: .day, in: .era, for: date) else {
    preconditionFailure("The calendar has no day for \(date)")
  }
  return day
}

public func loadProgress(from url: URL) throws -> LessonProgress {
  guard FileManager.default.fileExists(atPath: url.path) else { return LessonProgress() }
  return try JSONDecoder().decode(LessonProgress.self, from: Data(contentsOf: url))
}

public func saveProgress(_ progress: LessonProgress, to url: URL) throws {
  try FileManager.default.createDirectory(
    at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
  let encoder = JSONEncoder()
  encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
  try encoder.encode(progress).write(to: url, options: .atomic)
}
