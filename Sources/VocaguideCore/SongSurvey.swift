/// Chords estimated from official audio. `docs/RESEARCH.md` says how, and how often it is right.
private func survey(
  _ title: String, _ trust: SongChords.Trust, tempo: Double, isWholeSong: Bool, loop: String,
  chords: String
) -> SongChords {
  SongChords(
    id: title, title: title,
    note: isWholeSong
      ? "Estimated from the whole song." : "Estimated from a 30-second official preview.",
    tempo: tempo, trust: trust, chords: chords.split(separator: " ").map { voiced($0) },
    loop: timed(loop))
}

private func timed(_ loop: String) -> [Chord] {
  loop.split(separator: " ").map { item in
    let halves = item.split(separator: ":")
    guard halves.count == 2, let beats = Double(halves[1]) else {
      preconditionFailure("Bad loop item \(item)")
    }
    return voiced(halves[0], beats: beats)
  }
}

private let roots = [
  "C": 0, "D♭": 1, "D": 2, "E♭": 3, "E": 4, "F": 5, "F♯": 6, "G": 7, "A♭": 8, "A": 9, "B♭": 10,
  "B": 11,
]
private let tones: [String: [Int]] = [
  "": [0, 4, 7], "m": [0, 3, 7], "6": [0, 4, 7, 9], "m6": [0, 3, 7, 9], "add9": [0, 2, 4, 7],
  "m7": [0, 3, 7, 10], "m9": [2, 3, 7, 10], "maj7": [0, 4, 7, 11], "maj9": [2, 4, 7, 11],
  "7": [0, 4, 7, 10], "9": [2, 4, 7, 10], "7(♭9)": [1, 4, 7, 10], "7(♭13)": [0, 4, 8, 10],
  "7(♯9♭13)": [3, 4, 8, 10], "9sus4": [2, 5, 7, 10], "dim7": [0, 3, 6, 9], "m7♭5": [0, 3, 6, 10],
]

/// Turns a chord name into playable notes: the root in the bass, the rest near middle C.
func voiced(_ name: Substring, beats: Double = 4) -> Chord {
  let rootLength = name.dropFirst().first.map { "♭♯".contains($0) } == true ? 2 : 1
  let quality = String(name.dropFirst(rootLength))
  guard let root = roots[String(name.prefix(rootLength))], let steps = tones[quality] else {
    preconditionFailure("Unknown chord \(name)")
  }
  let keys = steps.map { 56 + (root + $0 + 4) % 12 }.sorted()
  return Chord(String(name), bass: 36 + root, keys: keys, beats: beats)
}

let surveyedSongs: [SongChords] = [
  // Chord names and order from the chart at music-chord.com. The lengths are a guess.
  SongChords(
    id: "アガリ症", title: "アガリ症", note: "From a listener's chart. The chord lengths are a guess.",
    tempo: 104, trust: .clear, evidence: .listener,
    chords: "Dmaj7 D♭7 F♯m7 Fm7 Em7 A7".split(separator: " ").map { voiced($0) },
    loop: timed("Dmaj7:2 D♭7:2 F♯m7:2 Fm7:1 Em7:1 Dmaj7:2 D♭7:2 F♯m7:2 Em7:1 A7:1")),
  survey(
    "完全に不完全", .clear, tempo: 173, isWholeSong: false,
    loop: "Dmaj7:2 D♭9sus4:2 F♯m9:3 Bm9:1",
    chords: "F♯m9 Dmaj7 D♭9sus4 Bm9 D♭maj7"),
  survey(
    "最近やな夢を見ます", .clear, tempo: 133, isWholeSong: false,
    loop: "Em9:2 F♯7(♭9):1 F♯m9:1 Bm9:2 F♯7(♯9♭13):2 Gmaj7:2 F♯7:2 Em9:2 F♯maj7:2",
    chords: "Em9 F♯7 F♯7(♯9♭13) Gmaj7 Bm9 B7 F♯7(♭9) F♯m9"),
  survey(
    "罪悪感と矛盾な自我と共に", .clear, tempo: 110, isWholeSong: false,
    loop: "B♭m9:2 A♭maj7:2 G7(♯9♭13):2 Cm9:2 G7(♯9♭13):2 Fm9:2 G7(♯9♭13):2 Cm9:2",
    chords: "Cm9 G7(♯9♭13) Fm9 A♭maj7 B♭m9"),
  survey(
    "8月3X日", .clear, tempo: 190, isWholeSong: false,
    loop: "D♭7(♭13):4 Bm9:1 F♯m9:1.5 D♭7(♭9):1.5 F♯m:1 F♯maj7:2.5 Bm9:4.5",
    chords: "D♭7(♭9) Bm9 F♯m9 Dmaj7 A7(♭9) F♯m"),
  survey(
    "完璧主義", .clear, tempo: 168, isWholeSong: false,
    loop:
      "E♭maj7:3 Dm7:1 D7:4 Cm9:2 D7:2 Gmaj7:2.5 D7(♭13):1.5 E♭maj7:3 D7(♯9♭13):5 Cm9:2 Dm7:2 F♯maj9:2 C7:2",
    chords: "E♭maj7 D7(♭13) D7(♯9♭13) Cm9 Dm7 D7 G7"),
  survey(
    "一分間だけください", .clear, tempo: 170, isWholeSong: false,
    loop: "D7(♯9♭13):3.5 Dmaj9:3 Gm9:1.5 Fmaj9:2 E♭maj7:1 D:3.5 Gm9:1.5",
    chords: "D E♭maj9 Gm9 E♭maj7 Dmaj7 Fmaj9 A7(♭9) Fmaj7 F9sus4"),
  survey(
    "上手くいかない", .clear, tempo: 140, isWholeSong: false,
    loop: "Gm:2 G9sus4:2 Gm:2.5 Am9:1.5 Cm9:2 Dm9:2 Cm9:2 Dm9:2",
    chords: "Cm9 Gm9 Dm9 Dm7 Gm B♭maj9"),
  survey(
    "灰桜色", .clear, tempo: 133, isWholeSong: false,
    loop:
      "Dm9:3 Gm:2 G9sus4:2 A♭9sus4:1 Cm9:3 Dm9:3 Gmaj9:2 G9sus4:2.5 Cm9:3 Dm9:3 Gm9:3.5 C9sus4:2 Cm9:2",
    chords: "Dm9 Cm9 Gm9 G9sus4 Gmaj9"),
  survey(
    "成仏できない", .clear, tempo: 133, isWholeSong: false,
    loop:
      "Bmaj9:1.5 Fm9:2.5 G7:2.5 B7(♯9♭13):1.5 E♭:1 Am9:1.5 Bmaj7:1.5 Fm9:2.5 G7(♭13):3 Fm9:2.5 G7(♭13):2.5 A♭maj9:2.5 Gm7:3 Cm7:2 Am9:1 B♭6:1",
    chords: "Fm9 G7 G7(♭13) Bmaj7 B♭6 B7(♯9♭13) Cm9 Am9"),
  survey(
    "着包み", .rough, tempo: 110, isWholeSong: false,
    loop: "F♯maj7:4 Emaj9:1.5 F♯9sus4:1 F♯7(♯9♭13):1.5",
    chords: "F♯maj7 Em9 Bmaj7"),
  survey(
    "囚囚がつかない", .rough, tempo: 155, isWholeSong: true,
    loop: "Bm9:2.5 Bmaj9:1.5 Bm9:4",
    chords: "Bm9 F♯m9 E9sus4 E♭m9 E♭m7♭5 Em9 Bmaj9 E♭7(♯9♭13) F7(♭9) B9sus4 E9 Gm9"),
  survey(
    "猫になって現実逃避でもするか。", .rough, tempo: 146, isWholeSong: false,
    loop: "C9sus4:3 G7(♭13):2 G7:2 Gm9:1",
    chords: "Cm9 Fm9 Gmaj7 G7 G Cmaj9 G9sus4 G7(♯9♭13)"),
  survey(
    "なりたい不具合バスタイム", .rough, tempo: 171, isWholeSong: false,
    loop:
      "B♭6:2 Fm9:2 G7:1.5 Cm9:2 Dm7♭5:3 Fm9:1.5 G7:1.5 Cm9:2.5 B♭6:2 Fm9:2 G7:1.5 F7(♭9):1 Fm9:1.5 G7:2.5 Fm9:1.5 G7:1.5 Cm9:2.5",
    chords: "Fm9 G7 Cm9 Dm7♭5 Cm B♭6"),
  survey(
    "イ存症", .rough, tempo: 110, isWholeSong: false,
    loop: "F♯9sus4:2 D♭7(♭9):1 Dmaj9:1 Bm9:1.5 D♭7(♭9):2.5",
    chords: "F♯m9 Dmaj9 D♭7(♭9) D♭7(♯9♭13) Bm9 F♯9sus4"),
  survey(
    "怪段", .rough, tempo: 120, isWholeSong: false,
    loop: "Fm9:2 Gm9:2 Cm9:2 A9sus4:2 A♭7(♭9):2 Gm:1 G7(♭9):1 Cm9:3 Dm9:1",
    chords: "Fm9 Cm9 G7(♭9) C9sus4 F♯maj7 F7(♭9)"),
  survey(
    "あの小鳥のように", .rough, tempo: 180, isWholeSong: false,
    loop: "A6:4 Bm9:6.5 F♯9sus4:1.5 Em9:4",
    chords: "Em9 Bm9 A6 F♯m9 Dmaj9 F♯9sus4"),
  survey(
    "かくしごと", .rough, tempo: 110, isWholeSong: false,
    loop: "G7(♯9♭13):1 F♯7(♭9):1 Fm9:2 F♯7(♭9):2 B7(♯9♭13):1 B7(♭9):1",
    chords: "Fm9 F♯7(♭9) G7(♯9♭13) Cm9 B7(♯9♭13) F♯7(♯9♭13)"),
  survey(
    "脆弱性", .rough, tempo: 130, isWholeSong: false,
    loop: "Fadd9:2 Cmaj7:1 Cdim7:1 F9sus4:1.5 Fmaj7:3 F9sus4:1 D♭maj7:1 Cm9:2 Fdim7:1.5 Cm9:2",
    chords: "Cm9 F9sus4 D♭maj7 Fmaj7 Fm9 Fdim7 Cdim7 C9sus4"),
  survey(
    "アンハッピーバースデイ", .rough, tempo: 105, isWholeSong: false,
    loop: "Fm9:2 Gmaj7:2 Cmaj7:2 B♭6:2 A♭maj7:2 Gmaj9:1.5 Fm9:2.5 Gmaj7:2",
    chords: "B♭add9 Gmaj7 Cmaj7 A♭maj7 Fm9 Fm7 Cm9"),
  survey(
    "生気地なし", .rough, tempo: 135, isWholeSong: false,
    loop: "Cm9:1.5 F♯m7♭5:1 Cmaj9:1 F♯dim7:2 Cm9:2.5",
    chords: "Cm9 F♯dim7 Fm9 A♭maj9 Gm9"),
  survey(
    "7月6日", .rough, tempo: 104, isWholeSong: false,
    loop: "Gm6:2 E♭maj9:2 Cdim7:1 Dm9:1 E♭maj9:2 Gm9:1 B♭maj9:1 D7:2 Gm9:1.5 D7(♯9♭13):2.5",
    chords: "E♭maj9 D7(♭9) Gm7 Gm9"),
  survey(
    "不安", .rough, tempo: 174, isWholeSong: false,
    loop: "B♭m9:5 F♯maj7:1 F♯7(♯9♭13):1 F♯9sus4:6 F♯m9:2 F♯maj7:1",
    chords: "B♭m9 F♯9sus4 F♯maj7 F♯7(♭13) Bmaj9 F♯7(♯9♭13) F♯m9"),
  survey(
    "没", .rough, tempo: 131, isWholeSong: false,
    loop: "F♯m7:1 B9sus4:1 D♭7(♭13):2 Dmaj7:1.5 D♭maj7:2.5",
    chords: "D♭7(♭13) D♭maj7 Bmaj9 Dmaj7 E♭7(♭13) Ddim7 F♯m7"),
  survey(
    "レイトネス", .rough, tempo: 151, isWholeSong: true,
    loop: "Cm9:1.5 G7:2.5 Cm9:2 Am9:2",
    chords: "Cm9 G7(♯9♭13) A♭maj9 Am9 Gmaj7 F♯7(♭9) D♭maj9 Cm7 Cm Am7♭5 Gm9 Cmaj9"),
  survey(
    "なんで食べちゃったんだろ", .rough, tempo: 115, isWholeSong: false,
    loop: "Dmaj9:2.5 Gm7:1.5 Am9:2.5 Cm9:1.5 Dmaj9:2.5 Gmaj9:1.5 Bm9:2.5 E♭maj7:1.5",
    chords: "Dmaj9 E♭maj7 Bm9 Cm9 D7(♯9♭13) Dm9"),
  survey(
    "いえない", .rough, tempo: 145, isWholeSong: true,
    loop: "A7(♭9):1.5 B7(♭9):1.5 Gmaj7:1 E7(♯9♭13):2 F♯dim7:1 G7(♯9♭13):1",
    chords: "Bm9 A7(♭9) F♯7(♯9♭13) B7(♭9) Gmaj9 Em9 Am9 Gm9 E9sus4 B♭7(♯9♭13) A♭m9 E7(♯9♭13)"),
  survey(
    "夜の自販機", .rough, tempo: 174, isWholeSong: false,
    loop:
      "E♭dim7:2 A♭m9:1 D♭maj7:2 E9sus4:1.5 E♭7(♭9):1.5 D♭m9:1 Bm9:2 E♭7(♭9):2 E♭m9:2 A♭m9:1.5 D♭7:1 F6:1 E♭m9:1.5 Emaj9:1 F♯m:1 F♯maj9:2 E♭m7♭5:1.5 Bm9:1 F7(♯9♭13):1.5 E♭7(♯9♭13):3 D♭7(♭9):1",
    chords: "Bm9 F♯m9 D♭7(♭9) E♭m9 A♭m9 E♭7(♭9) D♭maj7 E♭m7♭5 Emaj7 E9sus4 F7(♭13) Emaj9"),
  survey(
    "最期で最後", .rough, tempo: 138, isWholeSong: false,
    loop: "F♯7(♭9):1 Cm9:1 D7(♯9♭13):2 F♯7(♯9♭13):3 Dmaj7:1",
    chords: "F♯7(♯9♭13) D7(♯9♭13) Cm9 D7 E♭maj9 D7(♭9) Em7♭5"),
  survey(
    "常日頃から", .rough, tempo: 105, isWholeSong: true,
    loop: "Em9:1 E7(♭9):1 F♯7:2 D♭7(♯9♭13):1 Cm9:2 D7(♯9♭13):1",
    chords:
      "B7(♭9) Cm9 E7(♭9) F♯7(♭9) Cmaj9 F♯7(♯9♭13) Gdim7 Em9 D♭7(♯9♭13) D7(♯9♭13) Fm9 E7(♯9♭13)"),
  survey(
    "10,000", .rough, tempo: 130, isWholeSong: false,
    loop: "D♭maj7:1.5 F♯m9:3.5 C7(♭9):1 Dmaj7:2 D♭7:2 F♯m7♭5:2 F7(♭9):1 B9sus4:1 D♭7(♭13):1 D9:1",
    chords: "F♯m9 F7(♭9) D♭maj7 D♭m9 F♯m7♭5 D♭7(♭13)"),
  survey(
    "現在心行形", .rough, tempo: 124, isWholeSong: false,
    loop: "Cm9:2 A♭m9:2 Fm9:2 F♯7(♯9♭13):2",
    chords: "Fm9 Cm9 G7(♭9) F♯7(♭13) A♭m9 D♭7(♭9) G7(♯9♭13) C9sus4 Gm9"),
]
