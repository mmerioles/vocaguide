private func concept(_ id: String, _ title: String, _ caption: String, _ chords: Chord...)
  -> Example
{
  example(
    "idea-\(id)", title, caption, tempo: 90, bars: chords.count, chords: chords,
    notes: comp(chords, hits: [(beat: 0, length: 3.8)]))
}

private func chord(_ name: String, _ bass: Int, _ keys: Int...) -> Chord {
  Chord(name, bass: bass, keys: keys)
}

private let gMinor7 = chord("Gm7", 43, 58, 62, 65)

/// Short chord comparisons, one chord per bar, each written for one lesson.
let conceptExamples = [
  concept(
    "key", "Same keys, two homes", "Only the bass note changes.",
    chord("Cm7", 48, 63, 67, 70), chord("E♭", 39, 63, 67, 70)),
  concept(
    "triad", "Three stacks", "Each one skips every other note of C minor.",
    chord("Cm", 48, 60, 63, 67), chord("Fm", 41, 53, 56, 60), chord("A♭", 44, 56, 60, 63)),
  concept(
    "third", "Major, then minor", "Only E moves, down to E♭.",
    chord("C", 48, 60, 64, 67), chord("Cm", 48, 60, 63, 67)),
  concept(
    "seventh", "Glow, then push", "G is the only note that changes. It drops to G♭.",
    chord("A♭maj7", 44, 56, 60, 63, 67), chord("A♭7", 44, 56, 60, 63, 66)),
  concept(
    "alter", "Adding color to G7", "Plain, then ♯9, then ♭13, then both.",
    chord("G7", 43, 59, 62, 65), chord("G7(♯9)", 43, 59, 62, 65, 70),
    chord("G7(♭13)", 43, 59, 63, 65), Chords.alteredG),
  concept(
    "fifth", "With D, then without", "The first is crowded. The second leaves out the 5th.",
    chord("G7(♯9♭13)", 43, 59, 62, 63, 65, 70), Chords.alteredG),
  concept(
    "pull", "Home, away, pull, home", "The third bar wants the fourth.",
    Chords.cMinor9, Chords.fMinor9, Chords.g7, Chords.cMinor9),
  concept(
    "borrowed", "Soft pull, strong pull", "Gm7 to home, then G7 to home. Only B♭ becomes B.",
    gMinor7, Chords.cMinor9, chord("G7", 43, 59, 62, 65), Chords.cMinor9),
  concept(
    "softpull", "Hard pull, soft pull", "Both use B♭ in the bass and land on E♭.",
    chord("B♭7", 46, 58, 62, 65, 68), chord("E♭", 39, 58, 63, 67),
    chord("A♭/B♭", 46, 60, 63, 68), chord("E♭", 39, 58, 63, 67)),
  concept(
    "sadfour", "The light goes out", "Only C moves, down to B.",
    chord("A♭", 44, 60, 63, 68), chord("A♭m", 44, 59, 63, 68), chord("E♭", 39, 58, 63, 67)),
  concept(
    "sharpfive", "Pull, then sharper pull", "G rises to A♭ in the second C7.",
    chord("C7", 48, 58, 64, 67), Chords.fMinor9, chord("C7(♯5)", 48, 58, 64, 68), Chords.fMinor9),
  concept(
    "twofive", "Three steps down", "Each bass note is a 5th above the next one.",
    Chords.bFlatMinor9, Chords.eFlat7, Chords.aFlatMajor7),
]
