/// Whose music it is.
public enum Artist: String, CaseIterable, Identifiable, Sendable {
  case nihoshika = "にほしか"
  case jamie = "Jamie Paige"
  case haraguchi = "原口沙輔"

  public var id: String { rawValue }
}

/// The chords of one song, section by section.
public struct Song: Identifiable, Sendable {
  public enum Trust: String, CaseIterable, Sendable {
    case exact = "Exact"
    case clear = "Clear"
    case rough = "Rough"
  }

  public let id: String
  public let artist: Artist
  public let title: String
  public let url: String
  public let note: String
  public let tempo: Double
  public let trust: Trust
  public let evidence: Evidence
  /// Every different chord in the song, in the order it first appears.
  public let chords: [Chord]
  public let sections: [Example]

  /// A song whose voicings were copied from released MIDI.
  init(
    id: String, artist: Artist, url: String, title: String, note: String, tempo: Double,
    chords: [Chord]
  ) {
    self.id = id
    self.artist = artist
    self.title = title
    self.url = url
    self.note = note
    self.tempo = tempo
    self.chords = chords
    trust = .exact
    evidence = .file
    sections = []
  }

  /// A song read as chord names. Each section is a name and a loop such as `Fm9:2 G7:2 Cm9:4`.
  init(
    _ title: String, _ artist: Artist, _ trust: Trust, _ evidence: Evidence, tempo: Double,
    url: String, note: String, sections: [(name: String, loop: String)]
  ) {
    let id = "\(artist)-\(title)"
    let loops = sections.map { timed($0.loop) }
    var seen: Set<String> = []
    self.id = id
    self.artist = artist
    self.title = title
    self.url = url
    self.note = note
    self.tempo = tempo
    self.trust = trust
    self.evidence = evidence
    chords = loops.joined().filter { seen.insert($0.name).inserted }.map { voiced($0.name) }
    self.sections = zip(sections, loops).map { section, loop in
      VocaguideCore.example(
        "\(id)-\(section.name)", section.name, "", tempo: tempo,
        bars: Int(loop.reduce(0) { $0 + $1.beats } / 4), chords: loop,
        notes: comp(loop, hits: [(beat: 0, length: 3.9), (beat: 4, length: 3.9)]))
    }
  }

  init(
    id: String, artist: Artist, title: String, url: String, note: String, tempo: Double,
    trust: Trust, evidence: Evidence, chords: [Chord], sections: [Example]
  ) {
    self.id = id
    self.artist = artist
    self.title = title
    self.url = url
    self.note = note
    self.tempo = tempo
    self.trust = trust
    self.evidence = evidence
    self.chords = chords
    self.sections = sections
  }

  /// Every chord held for one bar, for saving as a single MIDI file.
  public var example: Example {
    VocaguideCore.example(
      "\(id)-chords", title, note, tempo: tempo, bars: chords.count, chords: chords,
      notes: comp(chords, hits: [(beat: 0, length: 3.8)]))
  }
}
