/// The chords of one song, with the exact notes of the released MIDI.
public struct SongChords: Identifiable, Sendable {
  public let id: String
  public let title: String
  public let note: String
  public let tempo: Double
  public let chords: [Chord]

  /// Every chord held for one bar, for saving as a single MIDI file.
  public var example: Example {
    VocabuildCore.example(
      "\(id)-chords", title, note, tempo: tempo, bars: chords.count, chords: chords,
      notes: comp(chords, hits: [(beat: 0, length: 3.8)]))
  }
}

private func chord(_ name: String, _ bass: Int, _ keys: [Int], _ feeling: String) -> Chord {
  Chord(name, bass: bass, keys: keys, feeling: feeling)
}

public let nihoshikaChords = [
  SongChords(
    id: "heya", title: "部屋に照らされた光", note: "In C minor, as released.", tempo: 110,
    chords: [
      chord("Fm9", 41, [56, 60, 63, 67], "Opens the loop"),
      chord("G7(♯9♭13)", 43, [55, 59, 63, 65, 70], "The tense one"),
      chord("G7(♭13)", 43, [55, 59, 63, 65], "Tense, without the B♭"),
      chord("G7(♯9)", 43, [59, 62, 65, 70], "In the intro, with D kept"),
      chord("G7", 43, [55, 59, 62, 65], "The plain pull home"),
      chord("Cm9", 36, [48, 58, 62, 63, 67], "Home, wide"),
      chord("Cm9", 36, [55, 58, 62, 63], "Home, close together"),
      chord("Cm9/G", 43, [58, 62, 63, 67], "Home, with G in the bass"),
      chord("A♭maj9", 44, [58, 60, 63, 67], "Replaces Fm9 for a moment"),
      chord("F♯dim7", 42, [57, 60, 63, 66], "Slides down into Fm9"),
    ]),
  SongChords(
    id: "lyric", title: "リリックコンプレックス", note: "In C minor, as released.", tempo: 161,
    chords: [
      chord("Cm9", 36, [58, 62, 63, 67], "Starts the main loop"),
      chord("E♭7", 39, [58, 61, 63, 67], "Points at A♭"),
      chord("E♭7", 39, [61, 67, 70], "The same chord, lifted"),
      chord("D♭/E♭", 39, [61, 65, 68], "A quick passing chord"),
      chord("D♭/F", 41, [61, 65, 68], "The last step before A♭"),
      chord("A♭maj7", 32, [44, 60, 63, 67], "The warm landing"),
      chord("B♭m9", 34, [46, 56, 60, 61, 65], "Outside the key"),
      chord("E♭9sus4", 39, [58, 61, 65, 68], "Hangs, waiting"),
      chord("E♭7(♭9)", 39, [58, 61, 64, 67], "The wait turns sharp"),
      chord("E♭9sus4", 39, [56, 58, 61, 65], "Hanging, close together"),
      chord("Fm9", 41, [56, 60, 63, 67], "Away from home"),
      chord("Fm9", 41, [55, 56, 60, 63], "G and A♭ side by side"),
      chord("Fm11", 41, [56, 60, 63, 67, 70], "With B♭ added on top"),
      chord("G7(♯9♭13)", 43, [58, 59, 63, 65], "B♭ and B side by side"),
      chord("G7(♯9♭13)", 43, [59, 63, 65, 70], "The wider version"),
      chord("D7(♭9)", 38, [57, 60, 63, 66], "Pushes toward G"),
      chord("G7", 43, [59, 62, 65], "Plain and direct"),
      chord("F♯m7♭5", 42, [57, 60, 64], "Dodges the way home"),
      chord("B♭9(♯11)", 34, [56, 60, 64], "Bright and odd"),
      chord("E♭add9", 39, [55, 58, 65], "A clear, open landing"),
    ]),
  SongChords(
    id: "rei", title: "レイのつぶやき",
    note: "Moved to C minor. To play along with the song, go up a half step.", tempo: 123,
    chords: [
      chord("Cm7", 36, [48, 63, 67, 70], "Home, plain"),
      chord("A♭add9/C", 36, [48, 63, 68, 70], "One note up from home"),
      chord("Fm9", 41, [53, 63, 67, 68, 72], "G and A♭ side by side"),
      chord("Fm7", 53, [63, 65, 68, 72], "Fm9 with G moved to F"),
      chord("Fm7/E♭", 51, [53, 63, 65, 68, 72], "Passing down to D"),
      chord("C/D", 38, [50, 64, 67, 72], "Suddenly bright"),
      chord("Caug/D", 50, [64, 68, 72], "Bright, then bent"),
      chord("C9(♭5)", 36, [48, 62, 66, 70], "On the way to D♭"),
      chord("D♭maj9", 37, [49, 63, 65, 68, 72], "A half step above home"),
      chord("B♭m11", 34, [49, 63, 65, 68, 72], "D♭maj9 over a new bass"),
      chord("B♭m9", 46, [61, 65, 68, 72], "Outside the key"),
      chord("C7(♯5)", 48, [60, 64, 68, 70], "Pulls hard to Fm9"),
      chord("E♭m9", 51, [61, 65, 66, 70], "The surprise ending"),
    ]),
]
