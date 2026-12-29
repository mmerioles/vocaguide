public enum Mood: String, CaseIterable, Identifiable, Sendable {
  case nihoshika = "にほしか"
  case jamie = "Jamie Paige"
  case haraguchi = "原口沙輔"
  case dark = "Dark"
  case bittersweet = "Bittersweet"
  case bright = "Bright"
  case strange = "Strange"

  public var id: String { rawValue }

  /// The moods that belong to no artist.
  public static let general: [Mood] = [.dark, .bittersweet, .bright, .strange]
}

extension Artist {
  public var loops: [Loop] {
    let mood: Mood =
      switch self {
      case .nihoshika: .nihoshika
      case .jamie: .jamie
      case .haraguchi: .haraguchi
      }
    return VocaguideCore.loops.filter { $0.mood == mood }
  }

  /// Exact songs first, then the clearest readings.
  public var songs: [Song] {
    switch self {
    case .nihoshika: exactNihoshikaSongs + readNihoshikaSongs
    case .jamie: readJamieSongs
    case .haraguchi: readHaraguchiSongs
    }
  }
}

public struct Loop: Identifiable, Sendable {
  public let mood: Mood
  public let evidence: Evidence
  public let example: Example
  public var id: String { example.id }
}

private enum Feel {
  case held, push, offbeat, stabs, gallop

  var hits: [(beat: Double, length: Double)] {
    switch self {
    case .held: [(0, 3.9)]
    case .push: [(0, 1.4), (1.5, 0.45), (3, 0.9)]
    case .offbeat: [(0, 0.4), (0.5, 0.4), (1.5, 0.4), (2.5, 0.4), (3.5, 0.4)]
    case .stabs: [(0, 0.25), (0.75, 0.25), (1.5, 0.4), (2.75, 0.25), (3.5, 0.4)]
    case .gallop:
      [(0, 0.45), (0.5, 0.2), (0.75, 0.2), (1.5, 0.4), (2, 0.45), (2.5, 0.2), (2.75, 0.2)]
    }
  }
}

private func loop(
  _ id: String, _ title: String, _ caption: String, _ mood: Mood, _ evidence: Evidence = .idea,
  tempo: Double, _ feel: Feel, _ chords: [(Chord, Double)]
) -> Loop {
  let timed = chords.map { lasting($0.0, $0.1) }
  let bars = Int(timed.reduce(0) { $0 + $1.beats } / 4)
  return Loop(
    mood: mood, evidence: evidence,
    example: example(
      "loop-\(id)", title, caption, tempo: tempo, bars: bars, chords: timed,
      notes: comp(timed, hits: feel.hits)))
}

private func reuse(_ id: String, _ mood: Mood, _ evidence: Evidence) -> Loop {
  guard let example = Examples.find(id) else { preconditionFailure("No example \(id)") }
  return Loop(mood: mood, evidence: evidence, example: example)
}

private func chord(_ name: String, _ bass: Int, _ keys: Int...) -> Chord {
  Chord(name, bass: bass, keys: keys)
}

private let cm = chord("Cm", 48, 60, 63, 67)
private let cm7 = chord("Cm7", 48, 58, 63, 67)
private let cm9 = Chords.cMinor9
private let fm7 = chord("Fm7", 41, 56, 60, 63)
private let fm9 = Chords.fMinor9
private let gm7 = chord("Gm7", 43, 58, 62, 65)
private let gm9 = chord("Gm9", 43, 57, 58, 62, 65)
private let gm11 = chord("Gm11", 43, 58, 62, 65, 69, 72)
private let gAlt = Chords.alteredG
private let g7 = Chords.g7
private let gFlat13 = chord("G7(♭13)", 43, 55, 59, 63, 65)
private let gClose = chord("G7(♯9♭13)", 43, 58, 59, 63, 65)
private let cm9OverG = chord("Cm9/G", 43, 58, 62, 63, 67)
private let abMaj7 = Chords.aFlatMajor7
private let abMaj9 = chord("A♭maj9", 44, 58, 60, 63, 67)
private let abm6 = chord("A♭m6", 44, 59, 63, 65)
private let abm7OverB = chord("A♭m7/B", 47, 56, 63, 66)
private let bb = chord("B♭", 46, 58, 62, 65)
private let bb6 = chord("B♭6", 46, 58, 62, 65, 67)
private let bb9 = chord("B♭9", 46, 56, 60, 62, 65)
private let bb9Sharp11 = chord("B♭9(♯11)", 46, 56, 60, 64)
private let abOverBb = chord("A♭/B♭", 46, 56, 60, 63)
private let bbm9 = Chords.bFlatMinor9
private let ebMaj7 = chord("E♭maj7", 39, 58, 62, 67)
private let ebMaj9 = Chords.eFlatMajor9
private let ebAdd9 = chord("E♭add9", 39, 55, 58, 65)
private let ebOverG = chord("E♭/G", 43, 58, 63, 67)
private let eb7 = Chords.eFlat7
private let eb9Sus = chord("E♭9sus4", 39, 56, 58, 61, 65)
private let ebm9 = chord("E♭m9", 39, 58, 61, 65, 66)
private let dHalf = chord("Dm7♭5", 38, 56, 60, 62, 65)
private let d7Flat9 = chord("D7(♭9)", 38, 57, 60, 63, 66)
private let dbMaj9 = chord("D♭maj9", 49, 56, 60, 63, 65)
private let db9 = chord("D♭9", 49, 59, 63, 65)
private let cOverD = chord("C/D", 50, 55, 60, 64)
private let c7 = chord("C7", 48, 58, 64, 67)
private let c7Flat9 = chord("C7(♭9)", 48, 58, 61, 64, 67)
private let c7Sharp5 = chord("C7(♯5)", 48, 58, 64, 68)
private let fSharpDim7 = chord("F♯dim7", 42, 57, 60, 63, 66)
private let fSharpHalf = chord("F♯m7♭5", 42, 57, 60, 64)
private let bMaj7 = chord("Bmaj7", 47, 58, 63, 66)

public let loops: [Loop] =
  [
    reuse("night", .nihoshika, .file), reuse("door", .nihoshika, .file),
    reuse("bright", .jamie, .measured),
  ] + nihoshikaLoops + jamieLoops + haraguchiLoops + darkLoops + bittersweetLoops + brightLoops
  + strangeLoops

private let nihoshikaLoops = [
  loop(
    "drop", "The chromatic drop",
    "部屋に照らされた光, from about bar 18. The bass slips from F♯ down to F.",
    .nihoshika, .file, tempo: 110, .push, [(cm9, 2), (fSharpDim7, 2), (fm9, 2), (gAlt, 2)]),
  loop(
    "step-down", "Step down to home",
    "部屋に照らされた光, bars 17 and 18. The bass walks A♭, G, then C.",
    .nihoshika, .file, tempo: 110, .push, [(abMaj9, 2), (gAlt, 2), (cm9, 4)]),
  loop(
    "restless", "The restless climb",
    "レイのつぶやき, moved down a half step to fit C minor.",
    .nihoshika, .file, tempo: 123, .stabs, [(cm7, 2), (fm9, 2), (cOverD, 2), (dbMaj9, 2)]),
  loop(
    "swerve", "Same path, new ending",
    "The later section of レイのつぶやき, down a half step. E♭m9 swerves at the end.",
    .nihoshika, .file, tempo: 123, .push,
    [
      (fm9, 2), (bbm9, 2), (c7Sharp5, 2), (fm9, 2), (fm9, 2), (bbm9, 2), (c7Sharp5, 2), (ebm9, 2),
    ]),
  loop(
    "long-way", "The long way round",
    "The later section of リリックコンプレックス. Eight chords before it repeats.",
    .nihoshika, .file, tempo: 161, .push,
    [
      (cm9, 2), (fm9, 2), (d7Flat9, 2), (g7, 2), (fSharpHalf, 2), (fm9, 2), (bb9Sharp11, 2),
      (ebAdd9, 2),
    ]),
  loop(
    "float", "Home that floats",
    "部屋に照らされた光, bars 13 and 14. The bass moves to G while the keys stay on Cm9.",
    .nihoshika, .file, tempo: 110, .push, [(fm9, 2), (gFlat13, 2), (cm9, 2), (cm9OverG, 2)]),
  loop(
    "whole-section", "A whole section",
    "部屋に照らされた光, bars 17 to 24. Hear how he reorders the same few chords.",
    .nihoshika, .file, tempo: 110, .push,
    [
      (abMaj9, 2), (gAlt, 2), (cm9, 2), (fm9, 2), (gAlt, 2), (cm9, 2), (fSharpDim7, 2), (fm9, 2),
      (gFlat13, 2), (cm9, 4), (fm9, 2), (gAlt, 2), (cm9, 2), (fSharpDim7, 2), (fm9, 2),
    ]),
  loop(
    "every-step", "The A♭ door, every step",
    "リリックコンプレックス, the main loop with its quick passing chords left in.",
    .nihoshika, .file, tempo: 161, .push,
    [
      (cm9, 3.5), (eb7, 2.5), (chord("E♭7", 39, 61, 67, 70), 1),
      (chord("D♭/E♭", 39, 61, 65, 68), 0.5),
      (chord("D♭/F", 41, 61, 65, 68), 0.5), (abMaj7, 3.5), (bbm9, 2.5),
      (chord("E♭9sus4", 39, 58, 61, 65, 68), 1), (chord("E♭7(♭9)", 39, 58, 61, 64, 67), 1),
    ]),
  loop(
    "break", "The break",
    "リリックコンプレックス, bars 40 to 43. The third bar swaps the first two chords.",
    .nihoshika, .file, tempo: 161, .push,
    [(cm9, 2), (bbm9, 2), (fm9, 2), (gClose, 2), (bbm9, 2), (cm9, 2), (fm9, 2), (gAlt, 2)]),
  loop(
    "other-half", "The long way, other half",
    "リリックコンプレックス, from bar 48. Same route, but B♭m9 replaces the first Fm9.",
    .nihoshika, .file, tempo: 161, .push,
    [
      (cm9, 2), (bbm9, 2), (d7Flat9, 2), (g7, 2), (fSharpHalf, 2), (fm9, 2), (bb9Sharp11, 2),
      (ebAdd9, 2),
    ]),
  loop(
    "restless-full", "The restless climb, every step",
    "レイのつぶやき, bars 17 to 20, down a half step, with the passing chords left in.",
    .nihoshika, .file, tempo: 123, .push,
    [
      (cOverD, 1), (chord("C9(♭5)", 48, 62, 66, 70), 1), (dbMaj9, 2), (cm7, 2), (fm9, 1), (fm7, 1),
      (cOverD, 1), (chord("Caug/D", 50, 64, 68, 72), 1), (dbMaj9, 2), (cm7, 1),
      (chord("A♭add9/C", 48, 63, 68, 70), 1), (fm9, 2),
    ]),
  loop(
    "low-road", "The low road",
    "レイのつぶやき, bars 65 to 68, down a half step. B♭ goes under D♭maj9 the first time.",
    .nihoshika, .file, tempo: 123, .stabs,
    [
      (fm9, 2), (chord("B♭m11", 46, 61, 63, 65, 68, 72), 2), (cm7, 2), (fm9, 2), (cOverD, 2),
      (dbMaj9, 2), (cm7, 2), (fm9, 1), (fm7, 1),
    ]),
]

private let jamieLoops = [
  loop(
    "machine-turn", "The chorus turns away",
    "The second half of the Machine Love chorus, ending with the A♭ door.",
    .jamie, .measured, tempo: 175, .push,
    [
      (Chords.fMinor9Open, 4), (Chords.aFlatOverB, 2), (abm7OverB, 2), (cm7, 4), (bbm9, 2),
      (eb9Sus, 2),
    ]),
  loop(
    "machine-sway", "Sway and darken",
    "Machine Love, just after the chorus. The last half bar goes minor.",
    .jamie, .measured, tempo: 175, .offbeat,
    [(ebMaj9, 4), (abMaj7, 4), (ebMaj9, 4), (abMaj7, 2), (abm7OverB, 2)]),
  loop(
    "rot", "The ROT chorus, in your key",
    "ROT FOR CLOUT, read from the released stems and moved from D minor to C minor.",
    .jamie, .measured, tempo: 172, .stabs,
    [(abMaj7, 4), (db9, 4), (gm7, 4), (c7, 4), (fm9, 4), (db9, 4), (cm9, 8)]),
  loop(
    "falling-for-you", "Always moving",
    "I Wish That I Could Fall, from a listener's transcription, moved to E♭.",
    .jamie, .listener, tempo: 140, .push,
    [(fm9, 2), (bb6, 2), (cm7, 2), (bbm9, 2), (abMaj9, 2), (bb6, 2), (ebMaj9, 2), (cm7, 2)]),
]

private let haraguchiLoops = [
  loop(
    "igaku", "Dense and hovering",
    "The イガク loop moved down three half steps. The last chord is augmented.",
    .haraguchi, .file, tempo: 170, .stabs,
    [
      (chord("F13sus4", 41, 60, 63, 67, 70, 74), 4),
      (chord("Bmaj7(♯11)/G♭", 42, 59, 63, 66, 70, 77), 4), (gm11, 4),
      (chord("Emaj7(♯5)", 40, 64, 68, 72, 75), 4),
    ]),
  loop(
    "outside", "One shape, sliding",
    "The start of the 外のヒト chorus, from a listener's transcription, moved to C minor.",
    .haraguchi, .listener, tempo: 140, .stabs,
    [(cm9, 4), (chord("F♯m9", 42, 57, 61, 64, 68), 4), (gm9, 4), (abMaj9, 4)]),
  loop(
    "hitomania", "Four strange steps",
    "人マニア, bars 11 and 12 of the released MIDI, in its own key. No chord feels like home.",
    .haraguchi, .file, tempo: 150, .stabs,
    [
      (chord("F♯9sus4", 42, 61, 68, 76, 83), 2), (chord("G9/D", 50, 67, 71, 77, 81), 2),
      (chord("Adim7", 45, 66, 72, 75, 78), 2), (chord("E♭aug/D", 38, 63, 67, 71), 2),
    ]),
]

private let darkLoops = [
  loop(
    "two", "Two chords, all night", "Barely moves. Leaves room for a busy, wordy vocal.",
    .dark, tempo: 120, .offbeat, [(cm9, 4), (abMaj9, 4)]),
  loop(
    "sink", "Sinking floor", "The keys hold C minor while the bass falls by half steps.",
    .dark, tempo: 100, .held,
    [
      (cm, 4), (chord("Cm/B", 47, 60, 63, 67), 4), (chord("Cm/B♭", 46, 60, 63, 67), 4),
      (chord("Cm/A", 45, 60, 63, 67), 4),
    ]),
  loop(
    "stairs", "Down the stairs", "C, B♭, A♭, G in the bass. An old, dramatic walk down.",
    .dark, tempo: 150, .gallop, [(cm7, 4), (bb, 4), (abMaj7, 4), (g7, 4)]),
  loop(
    "home", "The minor two-five", "The classic jazz way back to C minor.",
    .dark, tempo: 110, .push, [(dHalf, 2), (gAlt, 2), (cm9, 4)]),
  loop(
    "sidestep", "Side-step home", "D♭9 replaces G7 and slides down a half step into home.",
    .dark, tempo: 130, .stabs, [(fm9, 4), (db9, 4), (cm9, 8)]),
  loop(
    "cold", "A colder room", "D♭maj9 is outside the key, and makes G7 hit harder.",
    .dark, tempo: 96, .held, [(cm9, 4), (abMaj7, 4), (dbMaj9, 4), (g7, 4)]),
  loop(
    "sway", "Dark sway", "Home and away, with no real release.",
    .dark, tempo: 140, .gallop, [(cm9, 4), (fm9, 4)]),
  loop(
    "hope", "Hope, then no", "Looks up at E♭ major, then the altered G pulls it back.",
    .dark, tempo: 128, .push, [(cm9, 4), (ebMaj9, 4), (abMaj7, 4), (gAlt, 4)]),
]

private let bittersweetLoops = [
  loop(
    "marunouchi", "丸サ進行", "A J-pop and Vocaloid favourite. E♭7 leads straight back to A♭.",
    .bittersweet, tempo: 118, .stabs, [(abMaj7, 2), (g7, 2), (cm7, 2), (eb7, 2)]),
  loop(
    "royal-dark", "Royal road, darker", "The 王道 loop with an altered G in place of Gm7.",
    .bittersweet, tempo: 160, .offbeat, [(abMaj7, 4), (bb9, 4), (gAlt, 4), (cm9, 4)]),
  loop(
    "sunset", "Sunset", "A♭ turns minor. Only one note has to fall, from C to B.",
    .bittersweet, tempo: 92, .held, [(abMaj9, 4), (abm6, 4), (ebMaj9, 4), (cm9, 4)]),
  loop(
    "last-train", "Last train", "Starts bright and gives up a little in bar 4.",
    .bittersweet, tempo: 124, .push, [(ebMaj9, 4), (gm7, 4), (abMaj7, 4), (abm6, 4)]),
  loop(
    "back-door", "Back door", "D♭9 reaches E♭ from the unexpected side.",
    .bittersweet, tempo: 116, .push, [(abMaj7, 4), (db9, 4), (ebMaj9, 4), (cm9, 4)]),
  loop(
    "both", "Night loop meets the door", "にほしか's tense G, then the A♭ door, in one loop.",
    .bittersweet, tempo: 126, .push, [(fm9, 4), (gAlt, 4), (cm9, 4), (bbm9, 2), (eb7, 2)]),
]

private let brightLoops = [
  loop(
    "royal", "王道進行 (royal road)", "The big J-pop chorus loop. Always about to arrive.",
    .bright, tempo: 170, .offbeat, [(abMaj7, 4), (bb9, 4), (gm7, 4), (cm9, 4)]),
  loop(
    "komuro", "小室進行", "Starts sad and ends in the sun.",
    .bright, tempo: 150, .gallop, [(cm7, 4), (abMaj7, 4), (bb, 4), (ebMaj7, 4)]),
  loop(
    "canon", "カノン進行 (canon)", "Eight chords that feel like a story.",
    .bright, tempo: 144, .push,
    [
      (ebMaj7, 2), (bb, 2), (cm7, 2), (gm7, 2), (abMaj7, 2), (ebOverG, 2), (fm7, 2), (abOverBb, 2),
    ]),
  loop(
    "arrive", "Clean arrival", "The major two-five-one, then a step toward C minor.",
    .bright, tempo: 120, .push, [(fm9, 4), (bb9, 4), (ebMaj9, 4), (cm9, 4)]),
  loop(
    "glide", "Glide down", "The bass steps down the scale: A♭, G, F, E♭.",
    .bright, tempo: 108, .held, [(abMaj9, 4), (ebOverG, 4), (fm7, 4), (ebMaj7, 4)]),
  loop(
    "sparkle", "Sparkle turn", "C7(♭9) adds one bite of drama on the way to Fm9.",
    .bright, tempo: 132, .stabs, [(ebMaj9, 4), (c7Flat9, 4), (fm9, 4), (bb9, 4)]),
]

private let strangeLoops = [
  loop(
    "rise", "One note climbs", "Everything holds still while one note rises from B♭ to D♭.",
    .strange, tempo: 112, .offbeat,
    [
      (chord("E♭", 39, 58, 63, 67), 4), (chord("E♭aug", 39, 59, 63, 67), 4),
      (chord("Cm/E♭", 39, 60, 63, 67), 4), (chord("E♭7", 39, 61, 63, 67), 4),
    ]),
  loop(
    "trapdoor", "Trapdoor", "Bmaj7 drops the floor out from under E♭, then G pulls you back.",
    .strange, tempo: 138, .stabs, [(ebMaj9, 4), (bMaj7, 4), (abMaj9, 4), (gAlt, 4)]),
  loop(
    "fake-win", "The fake victory", "It should land on C minor. It lands on C major.",
    .strange, tempo: 156, .gallop,
    [(abMaj7, 4), (bb, 4), (chord("C", 48, 60, 64, 67), 8)]),
]

/// Looks through lesson examples and the loop library.
public func findExample(_ id: String) -> Example? {
  Examples.find(id) ?? conceptExamples.first { $0.id == id }
    ?? loops.first { $0.id == id }?.example
}
