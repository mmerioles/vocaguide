/// What the heatmap shows, worked out from the saved answers and review dates.
public struct StudyHistory: Sendable {
  public let answers: [Int: Int]
  public let today: Int

  public init(_ progress: LessonProgress, today: Int) {
    answers = progress.answers
    self.today = today
  }

  /// Days in a row, ending today, or yesterday if today has not started.
  public var currentStreak: Int {
    var day = answers[today] == nil ? today - 1 : today
    var length = 0
    while answers[day] != nil {
      length += 1
      day -= 1
    }
    return length
  }

  public var longestStreak: Int {
    answers.keys.filter { answers[$0 - 1] == nil }.map { start in
      var day = start
      while answers[day] != nil { day += 1 }
      return day - start
    }.max() ?? 0
  }

  /// Mean answers on the days that had any.
  public var dailyAverage: Int {
    guard !answers.isEmpty else { return 0 }
    return Int((Double(answers.values.reduce(0, +)) / Double(answers.count)).rounded())
  }
}

/// Reviews already planned for each day after today.
public func plannedReviews(_ progress: LessonProgress, after today: Int) -> [Int: Int] {
  Dictionary(grouping: progress.reviews.values.map(\.due).filter { $0 > today }, by: { $0 })
    .mapValues(\.count)
}

/// Shade from 0 (nothing) to 4 (a big day).
public func heatLevel(_ count: Int) -> Int {
  switch count {
  case ...0: 0
  case 1...3: 1
  case 4...7: 2
  case 8...14: 3
  default: 4
  }
}
