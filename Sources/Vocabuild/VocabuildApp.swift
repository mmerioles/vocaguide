import SwiftUI
import VocabuildCore

@main
struct VocabuildApp: App {
  @State private var store = ProgressStore(
    file: URL.applicationSupportDirectory.appending(path: "com.mmerioles.vocabuild/progress.json"))
  @State private var player = Player()

  var body: some Scene {
    Window("Vocabuild", id: "main") {
      RootView()
        .environment(store)
        .environment(player)
        .preferredColorScheme(.dark)
        .tint(Theme.accent)
        .foregroundStyle(Theme.text)
        .frame(minWidth: 860, minHeight: 560)
    }
    .defaultSize(width: 1080, height: 780)
  }
}

struct RootView: View {
  @AppStorage("page") private var page = "today"
  @Environment(ProgressStore.self) private var store
  @Environment(Player.self) private var player

  private let sections = [
    ("today", "Today", "sun.max"), ("roadmap", "Roadmap", "map"),
    ("artists", "Artists", "music.mic"), ("chords", "Chords", "pianokeys"),
    ("notes", "Notes", "note.text"),
  ]

  private var selection: Binding<String?> {
    Binding(
      get: { page.hasPrefix("lesson:") ? "roadmap" : page },
      set: { if let section = $0 { open(section) } })
  }

  var body: some View {
    NavigationSplitView {
      List(selection: selection) {
        ForEach(sections, id: \.0) { id, title, symbol in
          Label(title, systemImage: symbol).tag(id)
        }
      }
      .navigationSplitViewColumnWidth(170)
    } detail: {
      VStack(spacing: 0) {
        if let problem = store.problem {
          Text(problem).padding().frame(maxWidth: .infinity).foregroundStyle(Theme.background)
            .background(Theme.warning)
        }
        content
      }
      .background(Theme.background)
    }
  }

  @ViewBuilder private var content: some View {
    if page.hasPrefix("lesson:"), let lesson = lesson(String(page.dropFirst(7))) {
      LessonView(lesson: lesson, open: open).id(lesson.id)
    } else {
      switch page {
      case "roadmap": RoadmapView(open: open)
      case "artists": ArtistsView(open: open)
      case "chords": ChordsView()
      case "notes": NotesView(open: open)
      default: TodayView(open: open)
      }
    }
  }

  private func open(_ destination: String) {
    player.stop()
    page = destination
  }
}
