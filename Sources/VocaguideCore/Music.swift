public enum Part: String, CaseIterable, Sendable {
  case keys = "Keys"
  case bass = "Bass"
  case lead = "Lead"
  case drums = "Drums"
}

public struct Note: Equatable, Sendable {
  public let part: Part
  public let beat: Double
  public let length: Double
  public let pitch: Int
  public let velocity: Int

  public init(_ part: Part, beat: Double, length: Double, pitch: Int, velocity: Int = 96) {
    self.part = part
    self.beat = beat
    self.length = length
    self.pitch = pitch
    self.velocity = velocity
  }

  public var end: Double { beat + length }
}

public struct Chord: Identifiable, Equatable, Sendable {
  public let name: String
  public let bass: Int
  public let keys: [Int]
  public let beats: Double
  public let feeling: String

  /// Includes the notes, because one song can voice the same chord in several ways.
  public var id: String { "\(name) \(bass) \(keys)" }

  public init(_ name: String, bass: Int, keys: [Int], beats: Double = 4, feeling: String = "") {
    self.name = name
    self.bass = bass
    self.keys = keys
    self.beats = beats
    self.feeling = feeling
  }
}

public struct Example: Identifiable, Sendable {
  public let id: String
  public let title: String
  public let caption: String
  public let tempo: Double
  public let beats: Double
  public let chords: [Chord]
  public let notes: [Note]
}

private let flatNames = ["C", "D♭", "D", "E♭", "E", "F", "G♭", "G", "A♭", "A", "B♭", "B"]

/// Ableton Live calls MIDI note 60 "C3". Many other programs call it "C4".
public func liveNoteName(_ pitch: Int) -> String {
  "\(flatNames[pitch % 12])\(pitch / 12 - 2)"
}

public func pitchClassName(_ pitch: Int) -> String {
  flatNames[pitch % 12]
}

/// Plays each chord with the given hits, measured in beats from the start of the chord.
public func comp(_ chords: [Chord], hits: [(beat: Double, length: Double)]) -> [Note] {
  var start = 0.0
  var notes: [Note] = []
  for chord in chords {
    for hit in hits where hit.beat < chord.beats {
      let length = min(hit.length, chord.beats - hit.beat)
      let beat = start + hit.beat
      notes.append(Note(.bass, beat: beat, length: length, pitch: chord.bass))
      notes += chord.keys.map { Note(.keys, beat: beat, length: length, pitch: $0, velocity: 80) }
    }
    start += chord.beats
  }
  return notes
}

/// Reads a drum pattern where each character is one step and "x" is a hit.
public func drums(_ pattern: String, pitch: Int, step: Double = 0.25, bars: Int = 1) -> [Note] {
  let steps = Array(pattern)
  let length = Double(steps.count) * step
  return (0..<bars).flatMap { bar in
    steps.indices.filter { steps[$0] == "x" }.map {
      Note(.drums, beat: Double(bar) * length + Double($0) * step, length: step, pitch: pitch)
    }
  }
}

/// Delays every second 16th note to two thirds of the way through its eighth.
public func swing(_ notes: [Note]) -> [Note] {
  notes.map { note in
    let eighth = (note.beat * 2).rounded(.down) / 2
    let isOffbeat = abs(note.beat - eighth - 0.25) < 0.001
    return isOffbeat
      ? Note(
        note.part, beat: eighth + 1.0 / 3, length: min(note.length, 1.0 / 6), pitch: note.pitch,
        velocity: note.velocity)
      : note
  }
}
