import Foundation

public struct LessonProgress: Codable, Equatable, Sendable {
  public var finishedLessons: Set<String> = []
  public var traitRatings: [String: Int] = [:]

  public init() {}

  public func isDone(_ lesson: Lesson) -> Bool { finishedLessons.contains(lesson.id) }

  public func nextLesson(in lessons: [Lesson]) -> Lesson? {
    lessons.first { !isDone($0) }
  }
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
