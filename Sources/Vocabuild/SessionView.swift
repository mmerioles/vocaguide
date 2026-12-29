import SwiftUI
import VocabuildCore

struct SessionView: View {
  @State var session: StudySession
  let close: () -> Void
  @Environment(ProgressStore.self) private var store
  @Environment(Player.self) private var player
  @Environment(\.accessibilityReduceMotion) private var reduceMotion

  var body: some View {
    VStack(spacing: 0) {
      HStack(spacing: 16) {
        ProgressView(value: session.fraction).accessibilityLabel("Session progress")
        if !session.cards.isEmpty { Button("End", action: close) }
      }
      .padding(.horizontal, 32)
      .padding(.top, 20)
      if let card = session.cards.first, let lesson = lesson(card.lessonID) {
        CardView(card: card, lesson: lesson) { wasRight in
          player.stop()
          withAnimation(reduceMotion ? nil : .snappy) { session.next(wasRight: wasRight) }
        }
        .id(session.turn)
        .transition(.opacity)
      } else {
        finished
      }
    }
  }

  private var finished: some View {
    Page(title: "Nice work", subtitle: "That is one more day of practice.") {
      WeekView(days: store.progress.practiceDays, today: dayNumber())
      TrackView()
      Button("Done", action: close)
        .buttonStyle(.borderedProminent)
        .controlSize(.extraLarge)
        .keyboardShortcut(.defaultAction)
    }
  }
}

private struct CardView: View {
  let card: StudyCard
  let lesson: Lesson
  let next: (Bool) -> Void
  @Environment(ProgressStore.self) private var store
  @Environment(Player.self) private var player
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @AppStorage("answerSounds") private var answerSounds = true
  @State private var chosen: Int?
  @State private var isNewlyLearned = false
  @State private var order: [Int]

  init(card: StudyCard, lesson: Lesson, next: @escaping (Bool) -> Void) {
    self.card = card
    self.lesson = lesson
    self.next = next
    // Reviews repeat the question, so the answer must not stay in one place.
    _order = State(initialValue: lesson.question.options.indices.shuffled())
  }

  private var isRight: Bool { chosen == lesson.question.answer }
  private var deckName: String { decks.first { $0.id == lesson.deck }?.name ?? "" }

  var body: some View {
    Page(title: lesson.title, subtitle: card.teaches ? deckName : "\(deckName), review") {
      if card.teaches { explanation }
      question
      if chosen != nil {
        if !card.teaches { explanation }
      }
    }
    .safeAreaInset(edge: .bottom) {
      if chosen != nil { verdict.transition(.move(edge: .bottom).combined(with: .opacity)) }
    }
  }

  @ViewBuilder private var explanation: some View {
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
  }

  private var question: some View {
    Panel {
      Text(lesson.question.text).font(.title3.bold())
      ForEach(Array(order.enumerated()), id: \.element) { position, option in
        Button {
          choose(option)
        } label: {
          HStack(spacing: 10) {
            Image(systemName: symbol(for: option)).foregroundStyle(color(for: option))
              .symbolEffect(.bounce, value: !reduceMotion && isRight && option == chosen)
            Text(lesson.question.options[option])
            Spacer(minLength: 0)
            Text("\(position + 1)").font(.caption).foregroundStyle(Theme.quiet)
          }
          .padding(11)
          .background(Theme.background, in: RoundedRectangle(cornerRadius: 8))
          .overlay {
            RoundedRectangle(cornerRadius: 8)
              .stroke(
                color(for: option),
                lineWidth: chosen != nil && option == lesson.question.answer ? 1.5 : 0)
          }
          .contentShape(Rectangle())
        }
        .buttonStyle(SoftPress())
        .keyboardShortcut(KeyEquivalent(Character("\(position + 1)")), modifiers: [])
        .disabled(chosen != nil)
      }
    }
  }

  private var verdict: some View {
    HStack(spacing: 16) {
      VStack(alignment: .leading, spacing: 3) {
        Text(isRight ? "Yes" : "Not quite. You will see this again soon.").font(.headline)
          .foregroundStyle(isRight ? Theme.accent : Theme.warning)
        Text(lesson.question.because)
        if isNewlyLearned, let piece = trackPiece(for: lesson) {
          Text("Your track gained \(piece.name).").foregroundStyle(Theme.quiet)
        }
      }
      Spacer()
      Button("Continue") { next(isRight) }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
        .keyboardShortcut(.defaultAction)
    }
    .padding(.horizontal, 32)
    .padding(.vertical, 16)
    .background(Theme.panel)
  }

  private func choose(_ option: Int) {
    let wasDone = store.progress.isDone(lesson)
    withAnimation(reduceMotion ? nil : .snappy) { chosen = option }
    store.change { $0.answer(lesson, isRight: isRight, on: dayNumber()) }
    isNewlyLearned = !wasDone && isRight
    if isRight, answerSounds, let chime = chime(for: lesson) { player.ring(chime) }
  }

  private func symbol(for option: Int) -> String {
    guard chosen != nil else { return "circle" }
    if option == lesson.question.answer { return "checkmark.circle.fill" }
    return option == chosen ? "xmark.circle" : "circle"
  }

  private func color(for option: Int) -> Color {
    guard chosen != nil else { return Theme.quiet }
    if option == lesson.question.answer { return Theme.accent }
    return option == chosen ? Theme.warning : Theme.quiet
  }
}
