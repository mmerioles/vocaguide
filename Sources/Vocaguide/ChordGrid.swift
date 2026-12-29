import SwiftUI
import VocaguideCore

/// Chords to click and hear.
struct ChordGrid: View {
  let chords: [Chord]
  @Environment(Player.self) private var player

  var body: some View {
    LazyVGrid(columns: [GridItem(.adaptive(minimum: 210), spacing: 12)], spacing: 12) {
      ForEach(chords) { button($0) }
    }
  }

  private func button(_ chord: Chord) -> some View {
    let example = Examples.chord(chord)
    let isPlaying = player.playingID == example.id
    return Button {
      player.toggle(example)
    } label: {
      VStack(alignment: .leading, spacing: 6) {
        Text(chord.name).font(.title2.bold())
        if !chord.feeling.isEmpty { Text(chord.feeling) }
        Text(chord.keys.map(liveNoteName).joined(separator: " ")).foregroundStyle(Theme.quiet)
        Text("Bass \(liveNoteName(chord.bass))").foregroundStyle(Theme.quiet)
      }
      .frame(maxWidth: .infinity, minHeight: 72, alignment: .topLeading)
      .padding(14)
      .background(Theme.panel, in: RoundedRectangle(cornerRadius: 10))
      .overlay {
        RoundedRectangle(cornerRadius: 10).stroke(Theme.accent, lineWidth: isPlaying ? 2 : 0)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(SoftPress())
  }
}
