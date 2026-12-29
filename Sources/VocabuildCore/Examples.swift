public enum DrumPitch {
  public static let kick = 36
  public static let snare = 38
  public static let hat = 42
}

public enum Chords {
  public static let cMinor9 = Chord(
    "Cm9", bass: 48, keys: [58, 62, 63, 67], feeling: "Home, but unsettled")
  public static let fMinor9 = Chord(
    "Fm9", bass: 41, keys: [56, 60, 63, 67], feeling: "Leaning away from home")
  public static let alteredG = Chord(
    "G7(♭13)", bass: 43, keys: [59, 63, 65, 70], feeling: "Tense, with G–B–E♭ inside")
  public static let g7 = Chord("G7", bass: 43, keys: [59, 62, 65, 67], feeling: "Pulls to C minor")
  public static let eFlat7 = Chord(
    "E♭7", bass: 39, keys: [58, 61, 63, 67], feeling: "Opens the door to A♭")
  public static let aFlatMajor7 = Chord(
    "A♭maj7", bass: 44, keys: [60, 63, 67], feeling: "Warm landing")
  public static let bFlatMinor9 = Chord(
    "B♭m9", bass: 46, keys: [56, 60, 61, 65], feeling: "A step outside the key")
  public static let aFlatOverB = Chord(
    "A♭maj7/B♭", bass: 46, keys: [55, 60, 63, 68], feeling: "Floating, almost arriving")
  public static let fMinor9Open = Chord(
    "Fm9 (open)", bass: 41, keys: [55, 60, 63, 68], feeling: "Bright start, minor bass")
  public static let eFlatMajor9 = Chord(
    "E♭maj9", bass: 39, keys: [58, 62, 65, 67], feeling: "Arrival, sweet and bright")
  public static let cMinor11 = Chord(
    "Cm11", bass: 48, keys: [58, 62, 65, 67], feeling: "Same shape, sadder floor")
  public static let augmented = Chord(
    "G augmented", bass: 43, keys: [55, 59, 63], feeling: "No clear home")

  public static let palette = [
    cMinor9, fMinor9, alteredG, g7, eFlat7, aFlatMajor7, bFlatMinor9, aFlatOverB, eFlatMajor9,
    cMinor11, augmented,
  ]
}

private func lasting(_ chord: Chord, _ beats: Double) -> Chord {
  Chord(chord.name, bass: chord.bass, keys: chord.keys, beats: beats, feeling: chord.feeling)
}

private func example(
  _ id: String, _ title: String, _ caption: String, tempo: Double, bars: Int,
  chords: [Chord] = [], notes: [Note]
) -> Example {
  Example(
    id: id, title: title, caption: caption, tempo: tempo, beats: Double(bars) * 4, chords: chords,
    notes: notes)
}

private func melody(_ notes: [(beat: Double, length: Double, pitch: Int)]) -> [Note] {
  notes.map { Note(.lead, beat: $0.beat, length: $0.length, pitch: $0.pitch) }
}

public enum Examples {
  private static let push = [
    (beat: 0.0, length: 1.4), (beat: 1.5, length: 0.45), (beat: 3.0, length: 0.9),
  ]
  private static let long = [(beat: 0.0, length: 3.8)]

  private static let nightLoop = [
    lasting(Chords.fMinor9, 2), lasting(Chords.alteredG, 2),
    lasting(Chords.cMinor9, 2), lasting(Chords.g7, 2),
  ]
  private static let doorLoop = [
    Chords.cMinor9, Chords.eFlat7, Chords.aFlatMajor7,
    lasting(Chords.bFlatMinor9, 2), lasting(Chords.eFlat7, 2),
  ]
  private static let brightLoop = [
    Chords.fMinor9Open, Chords.aFlatOverB, Chords.eFlatMajor9, Chords.cMinor11,
  ]

  private static let straightBeat =
    drums("x...x...x...x...", pitch: DrumPitch.kick, bars: 2)
    + drums("....x.......x...", pitch: DrumPitch.snare, bars: 2)
    + drums("x.xxx.xxx.xxx.xx", pitch: DrumPitch.hat, bars: 2)

  // Written for this app. Repeated notes and small steps, starting just before the bar.
  private static let hook = melody([
    (3.5, 0.25, 70), (3.75, 0.25, 72),
    (4, 0.25, 72), (4.25, 0.25, 72), (4.5, 0.25, 72), (4.75, 0.25, 70), (5, 0.5, 72),
    (5.5, 0.25, 74), (5.75, 0.25, 75), (6, 0.5, 74), (6.5, 0.5, 72),
    (7.5, 0.25, 70), (7.75, 0.25, 72),
    (8, 0.25, 72), (8.25, 0.25, 72), (8.5, 0.25, 72), (8.75, 0.25, 74), (9, 0.5, 75),
    (9.5, 0.25, 74), (9.75, 0.25, 72), (10, 0.5, 70), (10.5, 0.5, 67),
    (12, 0.5, 72), (12.5, 0.5, 72), (13, 0.5, 70), (13.5, 0.5, 68), (14, 1.5, 67),
  ])

  public static let all: [Example] = [
    example(
      "ninth", "Plain Cm, then Cm9",
      "The same chord twice. The second adds B♭ and D, and D rubs against E♭.",
      tempo: 90, bars: 2,
      chords: [Chord("Cm", bass: 48, keys: [60, 63, 67]), Chords.cMinor9],
      notes: comp([Chord("Cm", bass: 48, keys: [60, 63, 67]), Chords.cMinor9], hits: long)),
    example(
      "night", "The minor loop",
      "The harmony of 部屋に照らされた光 with a new rhythm written for this app.",
      tempo: 110, bars: 4, chords: nightLoop, notes: comp(nightLoop + nightLoop, hits: push)),
    example(
      "augmented", "G–B–E♭ on its own, then resolved",
      "The shared three notes, the chord built around them, then home.",
      tempo: 84, bars: 3, chords: [Chords.augmented, Chords.alteredG, Chords.cMinor9],
      notes: comp([Chords.augmented, Chords.alteredG, Chords.cMinor9], hits: long)),
    example(
      "door", "The A♭ door",
      "The harmony of リリックコンプレックス, with the rhythm simplified. Listen to bar 4.",
      tempo: 120, bars: 4, chords: doorLoop, notes: comp(doorLoop, hits: push)),
    example(
      "bright", "Two shapes, four bass notes",
      "The harmony of the Machine Love chorus. The right hand changes only once.",
      tempo: 130, bars: 4, chords: brightLoop, notes: comp(brightLoop, hits: push)),
    example(
      "straight", "Straight 16ths", "Every 16th sits exactly on the grid.",
      tempo: 110, bars: 2, notes: straightBeat),
    example(
      "swung", "Swung 16ths",
      "The same hits and the same velocities. Only the offbeat 16ths moved later.",
      tempo: 110, bars: 2, notes: swing(straightBeat)),
    example(
      "dodge", "Bass that dodges the kick",
      "Kick and bass never start together, so each one stays clear.",
      tempo: 140, bars: 2,
      notes: drums("x.....x...x.....", pitch: DrumPitch.kick, bars: 2)
        + drums("....x.......x...", pitch: DrumPitch.snare, bars: 2)
        + [0, 4].flatMap { bar in
          [(0.5, 36), (1.0, 36), (2.0, 39), (3.0, 34), (3.5, 36)].map {
            Note(.bass, beat: Double(bar) + $0.0, length: 0.4, pitch: $0.1)
          }
        }),
    example(
      "hook", "A small Teto-sized hook",
      "An original melody: repeated notes, small steps, and a pickup before the bar.",
      tempo: 120, bars: 4, chords: doorLoop, notes: comp(doorLoop, hits: push) + hook),
    example(
      "falling", "One note, falling bass",
      "The top note stays on G while the bass falls by half steps.",
      tempo: 96, bars: 3,
      notes: (0..<6).flatMap { index in
        [
          Note(.lead, beat: Double(index) * 2, length: 1.8, pitch: 67),
          Note(.bass, beat: Double(index) * 2, length: 1.8, pitch: 48 - index),
        ]
      }),
    example(
      "layers", "Add, and rarely remove",
      "Something joins every two bars and nothing leaves: chords, drums, bass, then melody.",
      tempo: 120, bars: 8, chords: doorLoop, notes: layers),
  ]

  private static let layers: [Note] = {
    let harmony = comp(doorLoop, hits: push)
    let twice = harmony + shifted(harmony, by: 16)
    let keys = twice.filter { $0.part == .keys }
    let bass = twice.filter { $0.part == .bass && $0.beat >= 16 }
    return keys + shifted(straightBeat + shifted(straightBeat, by: 8), by: 8) + bass
      + shifted(straightBeat, by: 24)
      + shifted(hook.filter { $0.beat >= 7.5 }, by: 16)
  }()

  private static func shifted(_ notes: [Note], by beats: Double) -> [Note] {
    notes.map {
      Note(
        $0.part, beat: $0.beat + beats, length: $0.length, pitch: $0.pitch, velocity: $0.velocity)
    }
  }

  public static func find(_ id: String) -> Example? {
    all.first { $0.id == id }
  }

  public static func chord(_ chord: Chord) -> Example {
    example(
      chord.name, chord.name, chord.feeling, tempo: 90, bars: 1, notes: comp([chord], hits: long))
  }
}
