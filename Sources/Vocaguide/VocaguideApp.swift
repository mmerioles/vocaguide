import SwiftUI
import VocaguideCore

@main
struct VocaguideApp: App {
  @State private var store = ProgressStore(
    file: URL.applicationSupportDirectory.appending(path: "com.mmerioles.vocaguide/progress.json"))
  @State private var book = SongBook(
    file: URL.applicationSupportDirectory.appending(path: "com.mmerioles.vocaguide/songs.json"))
  @State private var player = Player()

  var body: some Scene {
    Window("Vocaguide", id: "main") {
      RootView()
        .environment(store)
        .environment(book)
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
  @AppStorage("page") private var page = "home"
  @Environment(ProgressStore.self) private var store
  @Environment(Player.self) private var player
  @State private var session: StudySession?

  private let sections = [
    ("home", "Home", "house"), ("lessons", "Lessons", "rectangle.stack"),
    ("chords", "Chords", "pianokeys"),
  ]

  private var selection: Binding<String?> {
    Binding(
      get: { page },
      set: {
        guard let section = $0 else { return }
        player.stop()
        session = nil
        page = section
      })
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
    if let session {
      SessionView(session: session) {
        player.stop()
        self.session = nil
      }
    } else {
      switch page {
      case "lessons": LessonsView(start: start)
      case "chords": ChordsView()
      default: HomeView(start: start)
      }
    }
  }

  private func start(_ session: StudySession) {
    player.stop()
    self.session = session
  }
}
