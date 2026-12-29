import SwiftUI
import VocabuildCore

struct ChordsView: View {
  @Environment(Player.self) private var player
  @AppStorage("loopMood") private var mood = Mood.nihoshika
  @AppStorage("chordSong") private var songID = "heya"
  @State private var problem: String?

  var body: some View {
    Page(
      title: "Chords", subtitle: "The palette for C minor and E♭ major. Click one to hear it."
    ) {
      LazyVGrid(columns: [GridItem(.adaptive(minimum: 210), spacing: 12)], spacing: 12) {
        ForEach(Chords.palette) { chord in chordButton(chord) }
      }
      Text(
        "Note names follow Live, where middle C is C3. Other programs may call the same note C4."
      )
      .foregroundStyle(Theme.quiet)
      nihoshikaSection
      Text("\(loops.count) loops to steal from").font(.title2.bold())
      Picker("Mood", selection: $mood) {
        ForEach(Mood.allCases) { Text($0.rawValue).tag($0) }
      }
      .pickerStyle(.segmented)
      .labelsHidden()
      .onChange(of: mood) { player.stop() }
      LazyVStack(spacing: 14) {
        ForEach(loops.filter { $0.mood == mood }) {
          ExampleView(example: $0.example, evidence: $0.evidence)
        }
      }
    }
  }

  private var nihoshikaSection: some View {
    VStack(alignment: .leading, spacing: 14) {
      Text("にほしか\u{2019}s chords").font(.title2.bold())
      Picker("Song", selection: $songID) {
        ForEach(nihoshikaChords) { Text($0.title).tag($0.id) }
      }
      .pickerStyle(.segmented)
      .labelsHidden()
      .onChange(of: songID) { player.stop() }
      if let song = nihoshikaChords.first(where: { $0.id == songID }) {
        HStack {
          VStack(alignment: .leading, spacing: 4) {
            Text(song.note).foregroundStyle(Theme.quiet)
            EvidenceLabel(evidence: .file)
          }
          Spacer()
          SaveMIDIButton(
            title: "Save all \(song.chords.count) as MIDI…", example: song.example,
            problem: $problem)
        }
        if let problem { Text(problem).foregroundStyle(Theme.warning) }
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 210), spacing: 12)], spacing: 12) {
          ForEach(song.chords) { chord in chordButton(chord) }
        }
      }
    }
  }

  private func chordButton(_ chord: Chord) -> some View {
    let example = Examples.chord(chord)
    let isPlaying = player.playingID == example.id
    return Button {
      player.toggle(example)
    } label: {
      VStack(alignment: .leading, spacing: 6) {
        Text(chord.name).font(.title2.bold())
        Text(chord.feeling)
        Text(chord.keys.map(liveNoteName).joined(separator: " ")).foregroundStyle(Theme.quiet)
        Text("Bass \(liveNoteName(chord.bass))").foregroundStyle(Theme.quiet)
      }
      .frame(maxWidth: .infinity, minHeight: 104, alignment: .topLeading)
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
