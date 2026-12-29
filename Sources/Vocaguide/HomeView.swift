import SwiftUI
import VocaguideCore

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
      HeatmapView()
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
