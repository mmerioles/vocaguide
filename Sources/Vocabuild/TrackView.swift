import SwiftUI
import VocabuildCore

struct TrackView: View {
  @Environment(ProgressStore.self) private var store
  @Environment(Player.self) private var player
  @AppStorage("answerSounds") private var answerSounds = true

  private var doneCount: Int { allLessons.filter(store.progress.isDone).count }

  var body: some View {
    let track = track(for: store.progress)
    let isPlaying = player.playingID == track.id
    Panel {
      HStack(alignment: .firstTextBaseline) {
        Text("Your track").font(.headline)
        Spacer()
        Text("\(doneCount) of \(allLessons.count) pieces").foregroundStyle(Theme.quiet)
          .monospacedDigit()
      }
      Text("Every lesson adds a piece. The faint notes are still to come.")
        .foregroundStyle(Theme.quiet)
      PianoRoll(
        example: track, startedAt: isPlaying ? player.startedAt : nil, missing: trackNotes
      )
      .frame(height: 170)
      HStack {
        TrackButton()
        Spacer()
        Toggle("Answer sounds", isOn: $answerSounds).toggleStyle(.checkbox)
      }
    }
  }
}

struct TrackButton: View {
  @Environment(ProgressStore.self) private var store
  @Environment(Player.self) private var player

  var body: some View {
    let track = track(for: store.progress)
    let isPlaying = player.playingID == track.id
    Button(
      isPlaying ? "Stop" : "Play your track", systemImage: isPlaying ? "stop.fill" : "play.fill"
    ) { player.toggle(track) }
    .disabled(track.notes.isEmpty)
  }
}
