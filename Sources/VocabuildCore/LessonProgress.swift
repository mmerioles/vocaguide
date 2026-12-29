import Foundation

public struct LessonProgress: Codable, Equatable, Sendable {
  public var finishedSteps: Set<String> = []
  public var lessonNotes: [String: String] = [:]
  public var traitRatings: [String: Int] = [:]

  public init() {}

  public func isStepDone(_ step: Int, in lesson: Lesson) -> Bool {
    finishedSteps.contains(stepID(step, in: lesson))
  }

  public mutating func toggleStep(_ step: Int, in lesson: Lesson) {
    finishedSteps.formSymmetricDifference([stepID(step, in: lesson)])
  }

  public func isDone(_ lesson: Lesson) -> Bool {
    lesson.steps.indices.allSatisfy { isStepDone($0, in: lesson) }
  }

  public func nextLesson(in lessons: [Lesson]) -> Lesson? {
    lessons.first { !isDone($0) }
  }

  private func stepID(_ step: Int, in lesson: Lesson) -> String { "\(lesson.id)/\(step)" }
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
