import Foundation

/// The notes a song really plays, section by section.
///
/// They are transcribed for private study and stay on this Mac, outside the public repository.
public struct SongNotes: Codable, Sendable {
  public enum Origin: String, Codable, Sendable {
    case midi, stem, estimate, none
    case projectFile = "project file"
  }

  public struct Strike: Codable, Sendable {
    public let beat: Double
    public let length: Double
    public let pitches: [Int]
  }

  public struct Section: Codable, Sendable {
    public let name: String
    public let loop: String
    public let bars: Int
    /// One-based bar position in the song or preview.
    public let from: Double
    public let preview: Bool?
    public let keys: [Strike]
    public let bass: [Strike]
    public let melody: [Strike]
  }

  public let tempo: Double
  public let note: String
  public let chords: Origin
  public let bass: Origin
  public let melody: Origin
  /// The share of melody notes that every reading, or a repeat of the phrase, agreed on.
  public let melodyConfirmed: Double?
  public let sections: [Section]
}

public func loadSongNotes(from file: URL) throws -> [String: SongNotes] {
  try JSONDecoder().decode([String: SongNotes].self, from: Data(contentsOf: file))
}

extension Song {
  /// The same song with its real rhythm, voicings, bass line and melody.
  public func playing(_ real: SongNotes) -> Song {
    let sections = real.sections.map { section in
      VocaguideCore.example(
        "\(id)-\(section.name)", section.name, section.position,
        tempo: real.tempo, bars: section.bars, chords: section.realChords,
        notes: section.notes(.keys, section.keys, velocity: 80) + section.notes(.bass, section.bass)
          + section.notes(.lead, section.melody))
    }
    var seen: Set<String> = []
    return Song(
      id: id, artist: artist, title: title, url: url, note: real.note, tempo: real.tempo,
      trust: trust, evidence: evidence,
      chords: sections.flatMap(\.chords).filter { seen.insert($0.name).inserted },
      sections: sections)
  }
}

extension SongNotes.Section {
  fileprivate var position: String {
    let source = preview == true ? "preview" : "song"
    let bar = from.rounded(.down)
    let beat = 1 + (from - bar) * 4
    let offset = beat == 1 ? "" : ", beat \(beat.formatted())"
    return "From bar \(bar.formatted())\(offset) of the \(source)."
  }

  /// Each named chord with the voicing the song first gives it, or a plain one if none is struck.
  fileprivate var realChords: [Chord] {
    var start = 0.0
    return timed(loop).map { chord in
      let span = (start - 0.01)..<(start + chord.beats - 0.01)
      start += chord.beats
      guard let strike = keys.first(where: { span.contains($0.beat) && $0.pitches.count > 2 })
      else { return chord }
      let low = bass.first { span.contains($0.beat) }?.pitches.first
      return Chord(
        chord.name, bass: low ?? chord.bass, keys: strike.pitches, beats: chord.beats)
    }
  }

  fileprivate func notes(_ part: Part, _ strikes: [SongNotes.Strike], velocity: Int = 96) -> [Note]
  {
    strikes.flatMap { strike in
      strike.pitches.map {
        Note(part, beat: strike.beat, length: strike.length, pitch: $0, velocity: velocity)
      }
    }
  }
}
