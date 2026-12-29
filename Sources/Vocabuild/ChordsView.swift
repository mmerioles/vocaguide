import SwiftUI
import VocabuildCore

struct ChordsView: View {
  @Environment(Player.self) private var player
  @AppStorage("chordsTab") private var tab = "songs"
  @AppStorage("loopMood") private var mood = Mood.nihoshika
  @AppStorage("chordSong") private var songID = "heya"
  @State private var problem: String?

  var body: some View {
    Page(title: "Chords", subtitle: "Click any chord to hear it.") {
      Picker("Show", selection: $tab) {
        Text("にほしか songs").tag("songs")
        Text("Loops").tag("loops")
        Text("Your key").tag("palette")
      }
      .pickerStyle(.segmented)
      .labelsHidden()
      .onChange(of: tab) { player.stop() }
      switch tab {
      case "loops": loopSection
      case "palette": palette
      default: songSection
      }
    }
  }

  @ViewBuilder private var palette: some View {
    Text("Chords for C minor and E♭ major. Middle C is C3, as in Live.")
      .foregroundStyle(Theme.quiet)
    grid(Chords.palette)
  }

  @ViewBuilder private var loopSection: some View {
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

  @ViewBuilder private var songSection: some View {
    let index = nihoshikaSongs.firstIndex { $0.id == songID } ?? 0
    let song = nihoshikaSongs[index]
    HStack {
      Picker("Song", selection: $songID) {
        ForEach(SongChords.Trust.allCases, id: \.self) { trust in
          Section(trust.rawValue) {
            ForEach(nihoshikaSongs.filter { $0.trust == trust }) { Text($0.title).tag($0.id) }
          }
        }
      }
      .labelsHidden()
      .frame(maxWidth: 360)
      Button("Previous song", systemImage: "chevron.left") { move(to: index - 1) }
        .disabled(index == 0)
      Button("Next song", systemImage: "chevron.right") { move(to: index + 1) }
        .disabled(index == nihoshikaSongs.count - 1)
      Spacer()
      Text("\(index + 1) of \(nihoshikaSongs.count)").foregroundStyle(Theme.quiet).monospacedDigit()
    }
    .labelStyle(.iconOnly)
    .onChange(of: songID) { player.stop() }
    VStack(alignment: .leading, spacing: 5) {
      Text(song.title).font(.title2.bold())
      Text("\(song.trust.rawValue). \(meaning(of: song.trust))")
      Text(song.note).foregroundStyle(Theme.quiet)
      EvidenceLabel(evidence: song.evidence)
    }
    if let loop = song.loop { ExampleView(example: loop) }
    HStack {
      Text("\(song.chords.count) chords").font(.title3.bold())
      Spacer()
      SaveMIDIButton(title: "Save all as MIDI…", example: song.example, problem: $problem)
    }
    if let problem { Text(problem).foregroundStyle(Theme.warning) }
    grid(song.chords)
  }

  private func move(to index: Int) {
    songID = nihoshikaSongs[index].id
  }

  private func meaning(of trust: SongChords.Trust) -> String {
    switch trust {
    case .exact: "These are the notes in the released MIDI."
    case .clear: "Most bass notes should be right. Check the chord types by ear."
    case .rough: "A starting point only. Expect wrong chords."
    }
  }

  private func grid(_ chords: [Chord]) -> some View {
    LazyVGrid(columns: [GridItem(.adaptive(minimum: 210), spacing: 12)], spacing: 12) {
      ForEach(chords) { chord in chordButton(chord) }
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
