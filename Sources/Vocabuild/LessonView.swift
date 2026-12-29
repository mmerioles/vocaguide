import SwiftUI
import VocabuildCore

struct LessonView: View {
  let lesson: Lesson
  let open: (String) -> Void
  @Environment(ProgressStore.self) private var store
  @State private var notes = ""

  private var following: Lesson? {
    guard let index = allLessons.firstIndex(where: { $0.id == lesson.id }) else { return nil }
    return allLessons.dropFirst(index + 1).first
  }

  var body: some View {
    Page(title: lesson.title, subtitle: lesson.goal) {
      Panel {
        Text(lesson.why).lineSpacing(3)
        EvidenceLabel(evidence: lesson.evidence)
      }
      ForEach(lesson.exampleIDs.compactMap(Examples.find)) { ExampleView(example: $0) }
      VStack(alignment: .leading, spacing: 4) {
        Text("Do this").font(.title2.bold()).padding(.bottom, 6)
        ForEach(Array(lesson.steps.enumerated()), id: \.offset) { index, step in
          StepRow(step: step, isDone: store.progress.isStepDone(index, in: lesson)) {
            store.change { $0.toggleStep(index, in: lesson) }
          }
        }
      }
      Panel {
        Text("You are done when").font(.headline)
        Text(lesson.doneWhen)
      }
      if !lesson.sources.isEmpty {
        VStack(alignment: .leading, spacing: 10) {
          Text("Listen and read").font(.title2.bold())
          SourceLinks(sources: lesson.sources)
        }
      }
      VStack(alignment: .leading, spacing: 10) {
        Text("Your notes").font(.title2.bold())
        TextEditor(text: $notes)
          .font(.body)
          .scrollContentBackground(.hidden)
          .padding(8)
          .frame(height: 110)
          .background(Theme.panel, in: RoundedRectangle(cornerRadius: 10))
          .accessibilityLabel("Your notes for \(lesson.title)")
          .onChange(of: notes) { _, text in
            guard text != store.progress.lessonNotes[lesson.id, default: ""] else { return }
            store.change { $0.lessonNotes[lesson.id] = text.isEmpty ? nil : text }
          }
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
    .onAppear { notes = store.progress.lessonNotes[lesson.id, default: ""] }
  }
}

private struct StepRow: View {
  let step: Step
  let isDone: Bool
  let toggle: () -> Void

  var body: some View {
    Button(action: toggle) {
      HStack(alignment: .firstTextBaseline, spacing: 12) {
        Image(systemName: isDone ? "checkmark.circle.fill" : "circle")
          .foregroundStyle(isDone ? Theme.accent : Theme.quiet)
          .font(.title3)
        Text(step.tool.rawValue)
          .foregroundStyle(Theme.accent)
          .frame(width: 64, alignment: .leading)
        Text(step.text)
          .foregroundStyle(isDone ? Theme.quiet : Theme.text)
          .multilineTextAlignment(.leading)
        Spacer(minLength: 0)
      }
      .padding(.vertical, 7)
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityAddTraits(isDone ? .isSelected : [])
  }
}
