import SwiftUI
import VocabuildCore

struct LessonView: View {
  let lesson: Lesson
  let open: (String) -> Void
  @Environment(ProgressStore.self) private var store

  private var following: Lesson? {
    guard let index = allLessons.firstIndex(where: { $0.id == lesson.id }) else { return nil }
    return allLessons.dropFirst(index + 1).first
  }

  private var place: String {
    guard let stage = curriculum.first(where: { $0.lessons.contains { $0.id == lesson.id } }),
      let index = stage.lessons.firstIndex(where: { $0.id == lesson.id })
    else { return "" }
    return "\(stage.title), \(index + 1) of \(stage.lessons.count)"
  }

  var body: some View {
    Page(title: lesson.title, subtitle: place) {
      Text(lesson.idea).font(.title3).lineSpacing(5)
      ForEach(lesson.exampleIDs.compactMap(findExample)) { ExampleView(example: $0) }
      if let heard = lesson.heard {
        Panel {
          Text("In the songs").font(.headline)
          Text(heard.text)
          EvidenceLabel(evidence: heard.evidence)
          SourceLinks(sources: heard.sources)
        }
      }
      Panel {
        Text("Try it").font(.headline)
        HStack(alignment: .firstTextBaseline, spacing: 12) {
          Text(lesson.tryIt.tool.rawValue).foregroundStyle(Theme.accent)
          Text(lesson.tryIt.text)
        }
      }
      QuickCheck(question: lesson.question, isDone: store.progress.isDone(lesson)) {
        store.change { $0.finishedLessons.insert(lesson.id) }
      }
      HStack {
        Button("All lessons") { open("roadmap") }
        Spacer()
        if let following {
          Button("Next: \(following.title)") { open("lesson:\(following.id)") }
            .buttonStyle(.borderedProminent)
        }
      }
    }
  }
}

private struct QuickCheck: View {
  let question: Question
  let isDone: Bool
  let finish: () -> Void
  @State private var chosen: Int?

  private var isRight: Bool { chosen == question.answer }

  var body: some View {
    Panel {
      HStack {
        Text("Quick check").font(.headline)
        Spacer()
        if isDone { Label("Done", systemImage: "checkmark").foregroundStyle(Theme.accent) }
      }
      Text(question.text)
      ForEach(Array(question.options.enumerated()), id: \.offset) { index, option in
        Button {
          chosen = index
          if index == question.answer { finish() }
        } label: {
          HStack(spacing: 10) {
            Image(systemName: symbol(for: index)).foregroundStyle(color(for: index))
            Text(option)
            Spacer(minLength: 0)
          }
          .padding(10)
          .background(Theme.background, in: RoundedRectangle(cornerRadius: 8))
          .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(index == chosen ? .isSelected : [])
      }
      if chosen != nil {
        Text(isRight ? "Yes. \(question.because)" : "Not that one. Try again.")
          .foregroundStyle(isRight ? Theme.text : Theme.warning)
      }
    }
  }

  private func symbol(for index: Int) -> String {
    guard index == chosen else { return "circle" }
    return isRight ? "checkmark.circle.fill" : "xmark.circle"
  }

  private func color(for index: Int) -> Color {
    guard index == chosen else { return Theme.quiet }
    return isRight ? Theme.accent : Theme.warning
  }
}
