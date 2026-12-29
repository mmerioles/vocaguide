import SwiftUI
import VocabuildCore

struct HomeView: View {
  let start: (StudySession) -> Void
  @Environment(ProgressStore.self) private var store
  @AppStorage("newPerDay") private var newPerDay = 2
  @AppStorage("answerSounds") private var answerSounds = true

  var body: some View {
    let today = dayNumber()
    let due = dueLessons(store.progress, on: today)
    let new = newLessons(store.progress, on: today, perDay: newPerDay)
    Page(title: "Today", subtitle: "A few small ideas, every day.") {
      if due.isEmpty && new.isEmpty {
        finished
      } else {
        Panel {
          HStack(spacing: 34) {
            count(new.count, "new")
            count(due.count, "to review")
            Spacer()
            Button("Start") {
              start(StudySession(lessons: due + new, progress: store.progress))
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.extraLarge)
            .keyboardShortcut(.defaultAction)
          }
        }
      }
      WeekView(days: store.progress.practiceDays, today: today)
      TrackView()
      HStack(spacing: 24) {
        Stepper("New lessons a day: \(newPerDay)", value: $newPerDay, in: 1...5)
        Toggle("Answer sounds", isOn: $answerSounds).toggleStyle(.checkbox)
      }
      .foregroundStyle(Theme.quiet)
    }
  }

  private var finished: some View {
    Panel {
      Text("Done for today").font(.title.bold())
      Text("Come back tomorrow. A little time away helps it stick.").foregroundStyle(Theme.quiet)
      if let next = allLessons.first(where: { !store.progress.isDone($0) }) {
        Button("Learn one more") { start(StudySession(lesson: next)) }
      }
    }
  }

  private func count(_ number: Int, _ label: String) -> some View {
    VStack(alignment: .leading, spacing: 0) {
      Text("\(number)").font(.system(size: 34, weight: .bold)).monospacedDigit()
        .foregroundStyle(number == 0 ? Theme.quiet : Theme.text)
      Text(label).foregroundStyle(Theme.quiet)
    }
    .accessibilityElement(children: .combine)
  }
}

struct WeekView: View {
  let days: Set<Int>
  let today: Int

  var body: some View {
    HStack(spacing: 14) {
      ForEach((today - 6)...today, id: \.self) { day in
        VStack(spacing: 6) {
          Circle()
            .fill(days.contains(day) ? Theme.accent : Theme.panel)
            .overlay { Circle().stroke(day == today ? Theme.accent : Theme.line) }
            .frame(width: 20, height: 20)
          Text(name(of: day)).font(.caption).foregroundStyle(Theme.quiet)
        }
        .accessibilityElement()
        .accessibilityLabel("\(name(of: day)), \(days.contains(day) ? "practiced" : "no practice")")
      }
      Spacer()
      Text(days.count == 1 ? "1 day practiced" : "\(days.count) days practiced")
        .foregroundStyle(Theme.quiet)
    }
  }

  private func name(of day: Int) -> String {
    let date = Date.now.addingTimeInterval(Double(day - today) * 86_400)
    return date.formatted(.dateTime.weekday(.abbreviated))
  }
}
