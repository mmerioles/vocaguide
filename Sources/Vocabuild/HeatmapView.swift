import SwiftUI
import VocabuildCore

/// A year of study at a glance: one column per week, with planned reviews ahead of today.
struct HeatmapView: View {
  @Environment(ProgressStore.self) private var store
  @State private var hovered: Int?

  private let weeksBefore = 43
  private let weeksAfter = 8
  private let cell = 10.0
  private let gap = 3.0

  var body: some View {
    let today = dayNumber()
    let history = StudyHistory(store.progress, today: today)
    let planned = plannedReviews(store.progress, after: today)
    let first = firstDay(today)
    Panel {
      HStack(alignment: .top, spacing: gap) {
        ForEach(0..<(weeksBefore + 1 + weeksAfter), id: \.self) { week in
          VStack(spacing: gap) {
            Text(monthLabel(first + week * 7, isFirst: week == 0, today: today))
              .font(.system(size: 9)).foregroundStyle(Theme.quiet)
              .fixedSize()
              .frame(width: cell, height: 12, alignment: .leading)
            ForEach(0..<7, id: \.self) { row in
              let day = first + week * 7 + row
              square(day, today: today, answers: history.answers, planned: planned)
            }
          }
        }
      }
      HStack(spacing: 22) {
        if let hovered {
          Text(summary(hovered, today: today, answers: history.answers, planned: planned))
        } else {
          stat("Streak", days(history.currentStreak))
          stat("Longest", days(history.longestStreak))
          stat("Days studied", "\(history.answers.count)")
          stat("Daily average", "\(history.dailyAverage) cards")
        }
        Spacer()
        legend
      }
      .font(.callout)
      .foregroundStyle(Theme.quiet)
      .frame(height: 18)
    }
  }

  private func square(_ day: Int, today: Int, answers: [Int: Int], planned: [Int: Int])
    -> some View
  {
    let color =
      day > today
      ? planned[day] == nil ? Theme.background.opacity(0.5) : Theme.quiet.opacity(0.45)
      : shade(heatLevel(answers[day, default: 0]))
    return RoundedRectangle(cornerRadius: 2)
      .fill(color)
      .overlay {
        RoundedRectangle(cornerRadius: 2)
          .stroke(Theme.text, lineWidth: day == today || day == hovered ? 1 : 0)
      }
      .frame(width: cell, height: cell)
      .onHover { isInside in
        if isInside { hovered = day } else if hovered == day { hovered = nil }
      }
      .accessibilityElement()
      .accessibilityLabel(summary(day, today: today, answers: answers, planned: planned))
      .accessibilityHidden(answers[day] == nil && planned[day] == nil)
  }

  private func shade(_ level: Int) -> Color {
    level == 0 ? Theme.line.opacity(0.55) : Theme.accent.opacity([0.3, 0.5, 0.75, 1][level - 1])
  }

  private var legend: some View {
    HStack(spacing: gap) {
      Text("Less").font(.caption)
      ForEach(0..<5, id: \.self) { level in
        RoundedRectangle(cornerRadius: 2).fill(shade(level)).frame(width: cell, height: cell)
      }
      Text("More").font(.caption)
    }
    .accessibilityHidden(true)
  }

  private func stat(_ label: String, _ value: String) -> some View {
    HStack(spacing: 6) {
      Text(label)
      Text(value).foregroundStyle(Theme.text).fontWeight(.semibold).monospacedDigit()
    }
    .accessibilityElement(children: .combine)
  }

  private func days(_ count: Int) -> String { count == 1 ? "1 day" : "\(count) days" }

  private func summary(_ day: Int, today: Int, answers: [Int: Int], planned: [Int: Int]) -> String {
    let name = date(day, today: today).formatted(.dateTime.weekday().month().day())
    let count = day > today ? planned[day, default: 0] : answers[day, default: 0]
    let what =
      day > today
      ? count == 1 ? "1 review planned" : "\(count) reviews planned"
      : count == 1 ? "1 card" : "\(count) cards"
    return "\(name): \(what)"
  }

  private func firstDay(_ today: Int) -> Int {
    let calendar = Calendar.current
    let weekday = calendar.component(.weekday, from: .now)
    return today - (weekday - calendar.firstWeekday + 7) % 7 - weeksBefore * 7
  }

  private func date(_ day: Int, today: Int) -> Date {
    guard let date = Calendar.current.date(byAdding: .day, value: day - today, to: .now) else {
      preconditionFailure("The calendar cannot reach day \(day)")
    }
    return date
  }

  /// Names a month above the week that holds its first day.
  private func monthLabel(_ weekStart: Int, isFirst: Bool, today: Int) -> String {
    let end = date(weekStart + 6, today: today)
    let calendar = Calendar.current
    let startsMonth = calendar.component(.day, from: end) <= 7
    return startsMonth && !isFirst ? end.formatted(.dateTime.month(.abbreviated)) : ""
  }
}
