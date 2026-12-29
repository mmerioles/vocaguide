/// The part of the track that one lesson adds.
public struct TrackPiece: Sendable {
  public let name: String
  public let notes: [Note]
}

private typealias Phrase = [(beat: Double, length: Double, pitch: Int)]

private func piece(_ name: String, _ part: Part, velocity: Int = 96, _ notes: Phrase) -> TrackPiece
{
  TrackPiece(
    name: name,
    notes: notes.map {
      Note(part, beat: $0.beat, length: $0.length, pitch: $0.pitch, velocity: velocity)
    })
}

private func drumPiece(_ name: String, _ pattern: String, _ pitch: Int) -> TrackPiece {
  TrackPiece(name: name, notes: drums(pattern, pitch: pitch, step: 0.5))
}

// Written for this app: four bars around C minor, two beats per chord.
private let harmony: [[Int]] = [
  [58, 62, 63, 67], [56, 60, 63, 67], [56, 60, 62, 65], [58, 62, 65, 67],
  [58, 60, 63, 67], [56, 60, 62, 65], [59, 63, 65, 70], [58, 62, 63, 67],
]
private let bassLine: Phrase = [
  (0, 1.4, 48), (2, 1.4, 41), (4, 1.4, 46), (6, 1.4, 39), (8, 1.4, 44), (10, 1.4, 38),
  (12, 1.4, 43), (14, 1.4, 48), (3.5, 0.4, 45), (11.5, 0.4, 42),
  (1.5, 0.4, 48), (5.5, 0.4, 46), (7.5, 0.4, 39), (9.5, 0.4, 44), (13.5, 0.4, 43),
  (15.5, 0.4, 43),
]
private let melody: [Phrase] = [
  [(0, 0.5, 75), (0.5, 0.5, 74), (1, 0.75, 72)],
  [(2, 0.5, 72), (2.5, 0.5, 70), (3, 0.75, 68)],
  [(4, 0.5, 70), (4.5, 0.25, 72), (4.75, 0.25, 74), (5, 0.75, 74)],
  [(6, 0.5, 74), (6.5, 0.5, 70), (7, 0.75, 67)],
  [(8, 0.5, 72), (8.5, 0.5, 70), (9, 0.75, 72)],
  [(10, 0.5, 72), (10.5, 0.5, 74), (11, 0.75, 77)],
  [(12, 0.5, 75), (12.5, 0.5, 74), (13, 0.75, 71)],
  [(14, 1.75, 72)], [(5.75, 0.25, 72)], [(15.75, 0.25, 74)],
]
private let sparkle: Phrase = [
  (1.75, 0.25, 79), (3.75, 0.25, 80), (7.75, 0.25, 82), (9.75, 0.25, 84), (11.75, 0.25, 80),
  (15.5, 0.5, 86),
]
private let secondVoice: Phrase = [
  (0, 1.75, 67), (4, 1.75, 65), (8, 1.75, 63), (10, 1.75, 65), (14, 1.75, 63),
]

/// One piece per lesson, in lesson order. Each stage adds its own layer.
let trackPieces: [TrackPiece] =
  harmony.enumerated().map { index, keys in
    piece("a chord", .keys, velocity: 80, keys.map { (Double(index) * 2, 1.8, $0) })
  }
  + bassLine.map { piece("a bass note", .bass, [$0]) }
  + [
    drumPiece("the kick", "x.......x.......x.......x.......", DrumPitch.kick),
    drumPiece("the snare", "..x...x...x...x...x...x...x...x.", DrumPitch.snare),
    drumPiece("the first hats", "xxxxxxxxxxxxxxxx", DrumPitch.hat),
    drumPiece("the last hats", "................xxxxxxxxxxxxxxxx", DrumPitch.hat),
    drumPiece("an offbeat kick", ".....x.......x.......x.......x..", DrumPitch.kick),
    drumPiece("a last snare", "...............................x", DrumPitch.snare),
  ]
  + melody.map { piece("a melody phrase", .lead, $0) }
  + sparkle.map { piece("a high sparkle", .lead, velocity: 60, [$0]) }
  + secondVoice.map { piece("a second voice", .lead, velocity: 55, [$0]) }

public func trackPiece(for lesson: Lesson) -> TrackPiece? {
  allLessons.firstIndex { $0.id == lesson.id }.map { trackPieces[$0] }
}

public let trackNotes = trackPieces.flatMap(\.notes)

/// Everything earned so far, as one loop.
public func track(for progress: LessonProgress) -> Example {
  let earned = allLessons.filter(progress.isDone)
  return example(
    "track-\(earned.count)", "Your track", "It grows by one piece with every lesson.",
    tempo: 104, bars: 4, notes: earned.compactMap(trackPiece).flatMap(\.notes))
}

/// Two soft notes that climb through the stage. The last lesson rings the whole chord.
public func chime(for lesson: Lesson) -> Example? {
  guard let stage = curriculum.first(where: { $0.lessons.contains { $0.id == lesson.id } }),
    let index = stage.lessons.firstIndex(where: { $0.id == lesson.id })
  else { return nil }
  let ladder = [60, 63, 67, 70, 72, 74, 75, 79, 82, 84, 86]
  let isLast = index == stage.lessons.count - 1
  let rung = index * (ladder.count - 2) / max(1, stage.lessons.count - 1)
  let pitches = isLast ? [60, 67, 70, 74, 75, 79] : [ladder[rung], ladder[rung + 1]]
  return example(
    "chime", "Chime", "", tempo: 120, bars: 1,
    notes: pitches.enumerated().map { step, pitch in
      let beat = Double(step) * 0.2
      return Note(.keys, beat: beat, length: isLast ? 3 - beat : 0.7, pitch: pitch)
    })
}
