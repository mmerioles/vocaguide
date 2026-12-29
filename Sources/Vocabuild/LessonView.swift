import SwiftUI
import VocabuildCore

struct LessonView: View {
  let lesson: Lesson
  let open: (String) -> Void
  @Environment(ProgressStore.self) private var store
  @Environment(Player.self) private var player
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @AppStorage("answerSounds") private var answerSounds = true

  private var stage: Stage? {
    curriculum.first { $0.lessons.contains { $0.id == lesson.id } }
  }

  private var finishedStage: Stage? {
    stage.flatMap { $0.lessons.allSatisfy(store.progress.isDone) ? $0 : nil }
  }

  private var following: Lesson? {
    guard let index = allLessons.firstIndex(where: { $0.id == lesson.id }) else { return nil }
    return allLessons.dropFirst(index + 1).first
  }

  private var place: String {
    guard let stage,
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
      QuickCheck(
        question: lesson.question, isDone: store.progress.isDone(lesson),
        reward: trackPiece(for: lesson)?.name, finishedStage: finishedStage, finish: finish)
      HStack {
        Button("All lessons") { open("roadmap") }
        Spacer()
        if let following {
          Button("Next: \(following.title)") { open("lesson:\(following.id)") }
            .buttonStyle(.borderedProminent)
            .keyboardShortcut(store.progress.isDone(lesson) ? .defaultAction : nil)
        }
      }
    }
  }

  private func finish() {
    withAnimation(reduceMotion ? nil : .spring(duration: 0.45, bounce: 0.25)) {
      store.change { $0.finishedLessons.insert(lesson.id) }
    }
    if answerSounds, let chime = chime(for: lesson) { player.ring(chime) }
  }
}

private struct QuickCheck: View {
  let question: Question
  let isDone: Bool
  let reward: String?
  let finishedStage: Stage?
  let finish: () -> Void
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @State private var chosen: Int?
  @State private var rightAnswers = 0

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
          withAnimation(reduceMotion ? nil : .snappy) { chosen = index }
          guard index == question.answer else { return }
          if !reduceMotion { rightAnswers += 1 }
          finish()
        } label: {
          HStack(spacing: 10) {
            Image(systemName: symbol(for: index)).foregroundStyle(color(for: index))
              .symbolEffect(.bounce, value: index == question.answer ? rightAnswers : 0)
            Text(option)
            Spacer(minLength: 0)
          }
          .padding(10)
          .background(Theme.background, in: RoundedRectangle(cornerRadius: 8))
          .overlay {
            RoundedRectangle(cornerRadius: 8)
              .stroke(Theme.accent, lineWidth: index == chosen && isRight ? 1.5 : 0)
          }
          .contentShape(Rectangle())
        }
        .buttonStyle(SoftPress())
        .accessibilityAddTraits(index == chosen ? .isSelected : [])
      }
      if chosen != nil {
        Text(isRight ? "Yes. \(question.because)" : "Not that one. Try again.")
          .foregroundStyle(isRight ? Theme.text : Theme.warning)
      }
      if isRight, isDone, let reward {
        HStack {
          VStack(alignment: .leading, spacing: 3) {
            Text("This lesson added \(reward) to your track").fontWeight(.semibold)
            if let finishedStage {
              Text("\(finishedStage.title) is complete. \(finishedStage.outcome)")
                .foregroundStyle(Theme.accent)
            }
          }
          Spacer()
          TrackButton()
        }
        .transition(.opacity.combined(with: .move(edge: .top)))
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
