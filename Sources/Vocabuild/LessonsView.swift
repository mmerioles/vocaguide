import SwiftUI
import VocabuildCore

struct LessonsView: View {
  let start: (StudySession) -> Void
  @Environment(ProgressStore.self) private var store
  @AppStorage("deck") private var deckID = DeckID.nihoshika

  var body: some View {
    Page(title: "Lessons", subtitle: "Short lessons from each artist.") {
      Picker("Deck", selection: $deckID) {
        ForEach(decks) { Text($0.name).tag($0.id) }
      }
      .pickerStyle(.segmented)
      .labelsHidden()
      if let deck = decks.first(where: { $0.id == deckID }) { section(deck) }
    }
  }

  @ViewBuilder private func section(_ deck: Deck) -> some View {
    let lessons = deck.lessons
    let today = dayNumber()
    let due = dueLessons(store.progress, on: today, in: lessons)
    let new = Array(lessons.filter { !store.progress.isDone($0) }.prefix(2))
    HStack(alignment: .firstTextBaseline) {
      VStack(alignment: .leading, spacing: 4) {
        Text(deck.summary).font(.title3)
        Text("\(lessons.filter(store.progress.isDone).count) of \(lessons.count) learned")
          .foregroundStyle(Theme.quiet)
      }
      Spacer()
      if !(due + new).isEmpty {
        Button("Study this deck") {
          start(StudySession(lessons: due + new, progress: store.progress))
        }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
      }
    }
    VStack(spacing: 0) {
      ForEach(lessons) { lesson in
        row(lesson, today: today)
        if lesson.id != lessons.last?.id { Divider().overlay(Theme.line) }
      }
    }
    .background(Theme.panel, in: RoundedRectangle(cornerRadius: 10))
    if !deck.sources.isEmpty {
      VStack(alignment: .leading, spacing: 10) {
        Text("Listen and read").font(.title2.bold())
        SourceLinks(sources: deck.sources)
      }
    }
  }

  private func row(_ lesson: Lesson, today: Int) -> some View {
    let review = store.progress.reviews[lesson.id]
    return Button {
      start(StudySession(lesson: lesson))
    } label: {
      HStack(spacing: 12) {
        Image(systemName: review == nil ? "circle" : "checkmark.circle.fill")
          .foregroundStyle(review == nil ? Theme.quiet : Theme.accent)
          .accessibilityLabel(review == nil ? "New" : "Learned")
        Text(lesson.title).fontWeight(.medium)
        Spacer()
        if let review { Text(when(review.due - today)).foregroundStyle(Theme.quiet) }
      }
      .padding(.horizontal, 16)
      .padding(.vertical, 11)
      .contentShape(Rectangle())
    }
    .buttonStyle(SoftPress())
  }

  private func when(_ days: Int) -> String {
    switch days {
    case ...0: "Review today"
    case 1: "Review tomorrow"
    default: "Review in \(days) days"
    }
  }
}
