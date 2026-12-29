import SwiftUI
import VocaguideCore

struct ChordsView: View {
  @Environment(Player.self) private var player
  @AppStorage("chordsTab") private var tab = Artist.nihoshika.rawValue

  var body: some View {
    Page(title: "Chords", subtitle: "Click any chord to hear it.") {
      Picker("Show", selection: $tab) {
        ForEach(Artist.allCases) { Text($0.rawValue).tag($0.rawValue) }
        Text("General").tag("General")
      }
      .pickerStyle(.segmented)
      .labelsHidden()
      .onChange(of: tab) { player.stop() }
      if let artist = Artist(rawValue: tab) {
        ArtistChords(artist: artist).id(artist)
      } else {
        general
      }
    }
  }

  @ViewBuilder private var general: some View {
    ForEach(Mood.general) { mood in
      LoopList(title: mood.rawValue, loops: loops.filter { $0.mood == mood })
    }
    Text("Every chord in your key").font(.title2.bold()).padding(.top, 12)
    Text("For C minor and E♭ major. Middle C is C3, as in Live.").foregroundStyle(Theme.quiet)
    ChordGrid(chords: Chords.palette)
  }
}

private struct LoopList: View {
  let title: String
  let loops: [Loop]

  var body: some View {
    Text(title).font(.title2.bold()).padding(.top, 12)
    LazyVStack(spacing: 14) {
      ForEach(loops) { ExampleView(example: $0.example, evidence: $0.evidence) }
    }
  }
}

/// One artist's songs, a song at a time, then loops written in your key.
private struct ArtistChords: View {
  let artist: Artist
  @Environment(Player.self) private var player
  @AppStorage private var songID: String
  @State private var problem: String?

  init(artist: Artist) {
    self.artist = artist
    _songID = AppStorage(wrappedValue: "", "song-\(artist)")
  }

  var body: some View {
    let songs = artist.songs
    let index = songs.firstIndex { $0.id == songID } ?? 0
    picker(songs, index: index)
    details(songs[index])
    LoopList(title: "Loops in your key", loops: artist.loops)
  }

  private func picker(_ songs: [Song], index: Int) -> some View {
    HStack {
      Picker("Song", selection: Binding(get: { songs[index].id }, set: { songID = $0 })) {
        ForEach(Song.Trust.allCases, id: \.self) { trust in
          let group = songs.filter { $0.trust == trust }
          if !group.isEmpty {
            Section(trust.rawValue) { ForEach(group) { Text($0.title).tag($0.id) } }
          }
        }
      }
      .labelsHidden()
      .frame(maxWidth: 360)
      Button("Previous song", systemImage: "chevron.left") { songID = songs[index - 1].id }
        .disabled(index == 0)
      Button("Next song", systemImage: "chevron.right") { songID = songs[index + 1].id }
        .disabled(index == songs.count - 1)
      Spacer()
      Text("\(index + 1) of \(songs.count)").foregroundStyle(Theme.quiet).monospacedDigit()
    }
    .labelStyle(.iconOnly)
    .onChange(of: songID) { player.stop() }
  }

  @ViewBuilder private func details(_ song: Song) -> some View {
    VStack(alignment: .leading, spacing: 5) {
      Text(song.title).font(.title2.bold())
      Text("\(song.trust.rawValue). \(meaning(of: song))")
      Text(song.note).foregroundStyle(Theme.quiet)
      HStack(spacing: 14) {
        EvidenceLabel(evidence: song.evidence)
        if let url = URL(string: song.url) {
          Link("About the song", destination: url).font(.caption)
        }
      }
    }
    if !song.sections.isEmpty {
      Text("The chords are from the song. The rhythm and voicings are this app's.")
        .foregroundStyle(Theme.quiet)
      ForEach(song.sections) { ExampleView(example: $0) }
    }
    HStack {
      Text("\(song.chords.count) chords").font(.title3.bold())
      Spacer()
      SaveMIDIButton(title: "Save all as MIDI…", example: song.example, problem: $problem)
    }
    if let problem { Text(problem).foregroundStyle(Theme.warning) }
    ChordGrid(chords: song.chords)
  }

  private func meaning(of song: Song) -> String {
    switch song.trust {
    case .exact: "Read from the released MIDI. Unusual chords get the closest simple name."
    case .clear: "Most chords should be right. Check the small details by ear."
    case .rough: "A starting point only. Expect wrong chords."
    }
  }
}
