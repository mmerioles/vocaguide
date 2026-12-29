/// Made from the study notes described in docs/RESEARCH.md. Best evidence first, then popularity.
let readNihoshikaSongs: [Song] = [
  Song(
    "アガリ症", .nihoshika, .clear, .measured, tempo: 104,
    url: "https://vocadb.net/S/631976",
    note:
      "Measured from the artist's official instrumental and matched against the published chart at music-chord.com, which gives the same bass movement and chords throughout.",
    sections: [
      (
        "Main loop (intro, verse)",
        "Dmaj7:2 D♭7:2 F♯m7:2 Fm7:1 Em7:1 Dmaj7:2 D♭7:2 F♯m7:2 Em7:1 A7:1"
      ),
      ("Chorus", "Bm7:2 D♭7:2 F♯m7:2 Fm7:1 Em7:1 Dmaj7:2 D♭7:2 F♯m7:2 Em7:1 E♭m7♭5:1"),
      ("Chorus ending", "Dmaj7:2 D♭7:2 F♯m7:4 Dmaj7:2 D♭7:2"),
      ("Last chorus, second half", "Bm7:2 D♭7:2 Dmaj7:1 E:1 D♭m7:1 F♯m7:1 Dmaj7:2 D♭7:2 F♯m7:4"),
    ]),
  Song(
    "没", .nihoshika, .clear, .measured, tempo: 131,
    url: "https://vocadb.net/S/442792",
    note:
      "Read from the artist's full instrumental, taking what most repeats agree on. Both loops come round six times. The key change near the end is read from one pass.",
    sections: [
      ("First loop", "Cmaj7:2 D6:1.5 E7:2.5 D7:2 Cmaj7:2 Bm7:2 Em7:2 D9sus4:2"),
      ("Second loop", "D♭7:2 F♯m7:1.5 E:0.5 Dmaj9:4 D♭7:2 F♯m9/D♭:2 Dmaj7:4"),
      ("Key change", "D♭7:2 F♯m7:2 D♭maj7:4 C7:2 Fm7:2 D♭maj9:4"),
    ]),
  Song(
    "猫になって現実逃避でもするか。", .nihoshika, .clear, .measured, tempo: 146,
    url: "https://vocadb.net/S/455670",
    note:
      "Read from the artist's full instrumental, taking what most repeats agree on. The main loop comes round 14 times. One short passage was unclear and is left out.",
    sections: [
      ("Main loop", "Fm9:4 G7:4 Cm7:2 Gm7:2 Cm7:2 Gm7:2"),
      ("Second loop", "Fm9:2 G7:2 Cm7:2 A7:2 Fm7:2 G7:2 Cm7:4"),
      ("Intro", "E♭maj9:2 B♭:2 F9sus4:2 G7:2 Fm9:4 G7:4"),
      ("Before the loop returns", "Fm9:8 E♭maj9:4 Cm:2 E♭aug:2"),
    ]),
  Song(
    "完璧主義", .nihoshika, .clear, .measured, tempo: 168,
    url: "https://vocadb.net/S/406824",
    note:
      "Read from the artist's full instrumental, taking what most repeats agree on. The whole piece is one loop played six times. The last bar changes on some passes.",
    sections: [
      ("Main loop", "E♭maj7:4 D7:4 Cm9:2 Dm7:2 G7:3 D7:1"),
      ("Main loop, other ending", "E♭maj7:4 D7:4 Cm9:2 Dm7:2 G7:2 C7:2"),
    ]),
  Song(
    "罪悪感と矛盾な自我と共に", .nihoshika, .clear, .measured, tempo: 110,
    url: "https://vocadb.net/S/462795",
    note:
      "Measured from the official instrumental's 30-second store preview; the main progression comes round twice in full with only its last two beats changing; the opening is read from one pass.",
    sections: [
      ("Main loop", "Fm9:2 G7:2 Cm9:2 B♭m9:2 A♭maj7:2 G7:2 Cm9:2 G7(♭13):2"),
      ("Second loop", "Fm9:2 G7:2 Cm9:2 B♭m9:2 A♭maj7:2 G7:2 Cm9:3 B♭add9:1"),
      ("Third loop", "Cm7:2 F7:1 B♭7:1 Am7♭5:2 A♭maj7:2 G7:2 Cm7:2"),
    ]),
  Song(
    "かくしごと", .nihoshika, .clear, .measured, tempo: 110,
    url: "https://vocadb.net/S/502281",
    note:
      "Read from the artist's full instrumental, taking what most repeats agree on. The main loop comes round seven times. A few one-time passages are left out.",
    sections: [
      ("Main loop", "Fm9:2 G7(♯9♭13):2 Cm7:2 G7:2 Fm9:2 G7:2 Cm7:2 Gm7:2"),
      ("Second loop", "A♭m6:2 B♭6:2 Cm7:4 Fm9:2 G:2 Cm7:2 G7:2"),
      ("Last loop", "Gm7:2 Fm9:2 G7:2 Cm7:2"),
    ]),
  Song(
    "なりたい不具合バスタイム", .nihoshika, .clear, .measured, tempo: 171,
    url: "https://vocadb.net/S/537598",
    note:
      "Read from the artist's full instrumental, taking what most repeats agree on. The song starts in D♭ minor and drops a half step to C minor. The E♭m11 is the least certain chord.",
    sections: [
      ("First loop, in D♭ minor", "D♭m:4 Eadd9:1 F♯m9:1.5 A♭7:1.5 D♭m:2 B9sus4:3 F♯m9:1.5 A♭7:1.5"),
      ("Second loop, in C minor", "Cm:2 E♭m11:3 Fm9:1.5 G7:1.5 Cm7:2.5 B♭9sus4:2.5 Fm9:1.5 G7:1.5"),
    ]),
  Song(
    "レイトネス", .nihoshika, .rough, .measured, tempo: 151,
    url: "https://vocadb.net/S/683506",
    note:
      "Measured from the artist's official drumless instrumental, averaging the repeats of each section; changes often land an eighth note early and are written on the beat.",
    sections: [
      ("Main loop", "A♭maj7:2 G7:2 Cm7:2 Am7♭5:2"),
      ("Second loop", "A♭maj7:2 G7:2 Cm7:4"),
      (
        "Third loop",
        "G7:2 Cm7:1 Fm7:2 G7:3 Am7♭5:2 E♭7:2 Fm7:2 G7:2 Cm7:2 Am7♭5:2 Dm7♭5:2 D♭m7:2 C9sus4:2 F♯7:2 Fm7:2 G7:2"
      ),
      ("Bridge", "Cm7:2 C7(♭9)/E:2 Dm7:2 G7:2 Cm7:2 Am7♭5:2 A♭maj7:2 Gm7:2"),
    ]),
  Song(
    "囚囚がつかない", .nihoshika, .rough, .measured, tempo: 155,
    url: "https://vocadb.net/S/782379",
    note:
      "Measured from the artist's official instrumental; the program alone was unsteady (0.50), so the chords come from averaging repeats and reading the bass line and tones by hand.",
    sections: [
      ("Main loop", "Bm9:4 Em11:1 F♯m7:1 F♯9/B♭:2 Bm9:4 Em11:1 Gmaj9:1 F♯7(♭13)/B♭:2"),
      (
        "Second loop",
        "E9sus4:2 F♯m7:2 Bm9:2 F♯7/B♭:2 Gmaj9:2 F♯m7:2 Bm9:2 B9/E♭:2 E9sus4:2 F♯m7:2 Bm9:2 F♯m7:2 Gmaj9:2 F♯m7:2 Bm9:2 E7/A♭:2"
      ),
      ("Bridge", "Gmaj9:2 F♯7(♭9):2 Bm9:4 Gmaj7:2 F♯m7:2 Bm9:2 E♭m7♭5:2"),
      ("Middle section", "Bm9:4 Em11:1 F♯7:1 F♯7/B♭:2 A♭m9:4 Em11:1 A9:1 F♯7(♭13)/B♭:2"),
    ]),
  Song(
    "いえない", .nihoshika, .rough, .measured, tempo: 145,
    url: "https://vocadb.net/S/776375",
    note:
      "Measured from the artist's official instrumental; chord changes often land an eighth note before the beat and are written on the beat here.",
    sections: [
      ("Main loop", "Cm9:2 A♭maj9:2 Fm7:2 Gm7:2"),
      ("Second loop", "Dm7:1 F9:3 B♭maj7:1 Gm7:3 Fm7:2 Gm7:2 Cm9:3 B♭6:1 Dm7:2 G7:2 Cm9:4"),
      ("Third loop", "Cm9:3 Cm/B:1 A♭maj7:2 G7:2 Cm9:2 E♭9:2 Dm7:2 D♭7:2"),
      ("Break", "F9sus4:2 Gm7:1 F9sus4:1 Em7♭5:2 E♭maj7:2 F9sus4:2 G7:2 F9sus4:4"),
    ]),
  Song(
    "着包み", .nihoshika, .rough, .measured, tempo: 110,
    url: "https://vocadb.net/S/408078",
    note:
      "Read from the artist's full instrumental, taking what most repeats agree on. The bass is steady, but some B chords could be major or minor.",
    sections: [
      ("Intro", "Bmaj9/F♯:4 Em9:2 F♯7:2"),
      ("Main loop", "Gmaj7:2 F♯:2 Bm9:2 F♯:2"),
      ("Bridge", "Em9:2 F♯7:2 Bm9:2 Am9:1 F♯7:1 Em9:2 F♯:2 Gmaj7:2 F♯:2"),
      ("Last loop", "B:2 B/F♯:2 Em9:2 F♯:2 B/F♯:4 Gmaj7:2 F♯:2"),
    ]),
  Song(
    "不安", .nihoshika, .rough, .measured, tempo: 174,
    url: "https://vocadb.net/S/406178",
    note:
      "Read from the artist's full instrumental, taking what most repeats agree on. The B chord in the first loop shows no clear third.",
    sections: [
      ("First loop", "B9sus4:2 F♯7:2 Gmaj7:3 F♯7:5 B9sus4:4"),
      ("Second loop", "F♯7:4 Bm9:6 F♯7:2 Gmaj7:3 Em9:1"),
    ]),
  Song(
    "夜の自販機", .nihoshika, .rough, .measured, tempo: 174,
    url: "https://vocadb.net/S/377775",
    note:
      "Read from the artist's full instrumental, taking what most repeats agree on. Changes often land an eighth note early and are written on the beat. Only the sections that repeat are given.",
    sections: [
      ("First loop", "Bm9:2 Faug:2 A6:2 E9sus4:2 Dmaj7:2 D♭7:2 E9sus4:2 D♭m7:2"),
      ("Second loop", "Bm9:2 E6:2 E♭m7:2 A♭m7:1 D♭7:1 Bm9:2 E9:2 F♯m7:2 D♭m7:2"),
      ("Third loop", "Bm9:1 F7:1 Emaj9:2 E♭7:1 D♭9:3 Dmaj7:2 E9:2 F♯m:3 E9sus4:1"),
    ]),
  Song(
    "常日頃から", .nihoshika, .rough, .measured, tempo: 105,
    url: "https://vocadb.net/S/644034",
    note:
      "Measured from the artist's official instrumental, averaging the repeats of each section and reading the bass line by hand.",
    sections: [
      ("Main loop", "D♭9:2 Cm7:2 Fm7:2 G7:2"),
      (
        "Second loop",
        "Fm7:2 Cm7:2 Gm7:2 Am7♭5:2 D♭9:2 Cm7:2 Gm7:2 G7(♯9♭13):2 Fm7:2 Cm7:2 Gm7:2 Cm7:2 Fm7:2 G7:2 Cm7:3 C9/E:1"
      ),
      ("Last section", "Fm7:2 G7:2 Cm7:2 C7(♭9)/E:2 Fm6:2 D♭9:2 Cm7:1 Cm/B:1 Am7♭5:2"),
      ("Last section, middle", "A♭6:2 G7:2 Cm9:2 C7(♭9)/G:2 Fm7:2 G7:2 Cm7:3 E♭7:1"),
    ]),
  Song(
    "現在心行形", .nihoshika, .rough, .measured, tempo: 124,
    url: "https://vocadb.net/S/541761",
    note:
      "Measured from the artist's official instrumental, averaging the repeats of each section and reading the bass line by hand.",
    sections: [
      ("Main loop", "Dm11:2 Cm9:2 Am7:2 A♭9:2"),
      ("Second loop", "G7:2 Cm:3 Cm/B♭:1 A♭maj7:2"),
      ("Third loop", "G7:2 C9sus4:2 E♭m6:2 Dm7♭5:2 G7:2 Cm7:2 A9sus4:2 Fm7:2"),
      ("Break", "Am7:2 A♭maj9:2 Dm7:2 Cm9:2 B♭m9:2 A♭:2 Dm11:2 Cm:2"),
    ]),
  Song(
    "脆弱性", .nihoshika, .rough, .measured, tempo: 130,
    url: "https://vocadb.net/S/434242",
    note:
      "Read from the artist's full instrumental, taking what most repeats agree on. The bass is the same on every repeat. The F chords move between major and minor, so check those by ear.",
    sections: [
      ("Main loop", "F7:2 Cm7:1 F7:1 D♭maj7:1 C7:1.5 F7:1.5"),
      (
        "Second loop",
        "F9sus4:2 Cm7:1 F7:1 D♭maj7:1 C7:1.5 C7/F:1.5 F:2 Cm6:1 F9sus4:1 D♭maj7:1 C7:1.5 F9sus4:1.5"
      ),
    ]),
  Song(
    "怪段", .nihoshika, .rough, .measured, tempo: 120,
    url: "https://vocadb.net/S/647339",
    note:
      "Measured from the official instrumental's 30-second store preview; the bass line is clear and each loop is seen about twice in the data.",
    sections: [
      ("Main loop", "Fm9:2 G7:2 Cm9:2 Am7♭5:2 A♭maj9:2 G7:2 Cm7:2.5 F♯maj7:1.5"),
      ("Second loop", "Cm9:4 Fm9:2 G7:2 Cm9:2 A♭maj9:2 Fm9:2 G7:2"),
    ]),
  Song(
    "8月3X日", .nihoshika, .rough, .measured, tempo: 190,
    url: "https://vocadb.net/S/807703",
    note:
      "Measured from the artist's official instrumental; a heavy kick drum hides the bass in the verse, so only the chorus, which repeats three times, and one clear passage are given.",
    sections: [
      ("Chorus, first part", "Cm11:4 D7(♭9):4 Gm7:4 B♭:4"),
      ("Chorus, second part", "E♭maj7:2 D7(♭9):6 Gm:2 B♭:6"),
      ("Chorus, third part", "Cm11:4 D7(♭9):4 E♭maj9:2 D7:2 Gm7:4"),
      ("Second loop", "Cm9:4 D7:4 Gm9:2 F♯m7:2 Fm7:2 E9sus4:2"),
    ]),
  Song(
    "7月6日", .nihoshika, .rough, .measured, tempo: 103.5,
    url: "https://vocadb.net/S/647521",
    note:
      "Measured from the artist's official instrumental; the program alone was unsteady (0.56), so the chords come from averaging repeats and reading the bass line by hand.",
    sections: [
      ("Main loop", "F9:2 Cm9:2 D7(♭9):2 Gm7:2"),
      (
        "Second loop",
        "Gm7:1.5 E♭7:1 A♭9:1 D♭7:0.5 Gm7:1.5 Em7♭5:1 E♭maj7:1.5 D7/C:1.5 Gm7:1 E♭maj7:1.5 Gm7:1 Cm7:1 D7:2"
      ),
    ]),
  Song(
    "灰桜色", .nihoshika, .rough, .measured, tempo: 200,
    url: "https://vocadb.net/S/693741",
    note:
      "Measured from the official instrumental's 30-second store preview; the bass line is very clear, the chord types above it less so; the pulse could also be counted at 100.",
    sections: [
      ("Main loop", "Gm:4 G9:2 A♭9:2 Cm9:4 Dm7:2 D7:2"),
      ("Second loop", "Gm:4 G9:4 Cm9:4 Dm7:2 D7:2"),
      ("Third loop", "Gm:4 Gm7:4 Cm9:2 C7:2 Dm7:4"),
      ("Fourth loop", "Cm9:4 Dm9:4 E♭maj7:4 Dm7:4"),
    ]),
  Song(
    "一分間だけください", .nihoshika, .rough, .measured, tempo: 170,
    url: "https://vocadb.net/S/619865",
    note:
      "Measured from the artist's official instrumental; the main loop repeats eight times with the same bass and chords.",
    sections: [
      ("Main loop", "E♭maj7:2 D7:2 Gm7:2 B♭:1 F:1 E♭maj7:2 D7:2 Gm:2 B♭/F:2"),
      ("Second loop", "E♭maj9:4 C9:2 D7(♯9♭13):2 E♭maj7:4 Gm:2 B♭/F:2"),
    ]),
  Song(
    "完全に不完全", .nihoshika, .rough, .measured, tempo: 173,
    url: "https://vocadb.net/S/807705",
    note:
      "Measured from the official instrumental's 30-second store preview; the first loop is four passes of a seven-beat pattern, which later becomes eight beats.",
    sections: [
      (
        "Main loop",
        "F♯m9:2 Bm9:1.5 Dmaj7:1.5 D♭7:2 F♯m9:2 Bm9:1.5 Dmaj7:1.5 D♭7:2 F♯m9:2 Bm9:1.5 Dmaj7:1.5 D♭7:2 F♯m9:2 Bm9:1.5 Dmaj7:1.5 D♭7:2"
      ),
      ("Second loop", "Bm9:1 Dmaj7:2 D♭7:2.5 F♯m9:2.5"),
    ]),
  Song(
    "上手くいかない", .nihoshika, .rough, .measured, tempo: 140,
    url: "https://vocadb.net/S/543905",
    note:
      "Measured from the official instrumental's 30-second store preview; the bass line is clear and the loop keeps returning with a different second half.",
    sections: [
      ("Main loop", "Cm9:2 Dm7:2 Gm7:4"),
      ("Second loop", "Cm9:2 Dm7:2 Gm9:2 B♭maj9:2"),
      ("Third loop", "Gm7:2 B♭add9:2 Cm7:2 Dm7:2"),
      ("Fourth loop", "Cm9:2 Dm7:2 G7:2 Cm7:2"),
    ]),
  Song(
    "最近やな夢を見ます", .nihoshika, .rough, .measured, tempo: 132.5,
    url: "https://vocadb.net/S/629890",
    note:
      "Measured from the official instrumental's 30-second store preview; readings agree well, but no whole phrase repeats exactly inside the preview.",
    sections: [
      ("Main loop", "Em9:4 F♯7:2 B7:2 Gmaj7:2 Em9:2 F♯7:2 F7:2"),
      ("Second loop", "Bm:2 F♯7:2 F♯7/B♭:2 B7:2 Gmaj7:2 Em9:2 F♯7:4"),
      ("Third loop", "Em9:2 F♯7:2 Bm9:2 F♯7:2 Gmaj7:2 F♯7:2 Em9:2 F♯7:2"),
      ("Fourth loop", "Em9:2 F♯7:2 Bm9:4 Em9:2 F♯7:2 Em9:2 Gmaj7:2"),
    ]),
  Song(
    "成仏できない", .nihoshika, .rough, .measured, tempo: 200,
    url: "https://vocadb.net/S/546053",
    note:
      "Measured from the official instrumental's 30-second store preview; the main loop repeats at least three times; the pulse could also be counted at 100.",
    sections: [
      ("Main loop", "Fm9:4 G7:4 Cm7:2 E♭6:2 B♭6:2 G7(♯5)/B:2"),
      ("Second loop", "A♭maj9:4 G7:4"),
    ]),
  Song(
    "10,000", .nihoshika, .rough, .measured, tempo: 130,
    url: "https://vocadb.net/S/535805",
    note:
      "Measured from the official instrumental's 30-second store preview; the bass line is clear, with some doubt where changes come early.",
    sections: [
      ("Main loop", "Dmaj7:2 D♭7:2 F♯m7:3 E6:1"),
      ("Second loop", "Bm7:2 D♭7:2 F♯m7:4"),
    ]),
  Song(
    "アンハッピーバースデイ", .nihoshika, .rough, .measured, tempo: 105,
    url: "https://vocadb.net/S/629888",
    note:
      "Measured from the official instrumental's 30-second store preview; the program agreed with itself only fairly well, but the bass line is clear and each pass matches.",
    sections: [
      ("Main loop", "Fm7:2 G7:2 Cm:2 B♭:2 A♭7:2 G7:2 Cm:1.5 B♭:1.5 G7:1"),
      ("Second loop", "Fm7:2 G7:2 Cm:2 B♭:2 A♭7:2 G7:1 Fm7:1"),
    ]),
  Song(
    "あの小鳥のように", .nihoshika, .rough, .measured, tempo: 180,
    url: "https://vocadb.net/S/570924",
    note:
      "Measured from the official instrumental's 30-second store preview; most of it is read from one or two passes, so chord colours are less certain than the bass.",
    sections: [
      ("Main loop", "A6:4 Bm7:2 B7:2 Dmaj9:2 D♭7:2 Em9:2 E7:2"),
      ("Second loop", "A6:4 Bm7:2 B♭m7:2 Am7:2 E♭7:2 Em9:2 E7:2"),
      ("Third loop", "E♭9:4 Dmaj9:2 A6:1 A♭m7:1 G9:4 Em9:4"),
      ("Fourth loop", "F♯m7:2 D♭m7:2 Bm7:2 B7:2"),
    ]),
  Song(
    "イ存症", .nihoshika, .rough, .measured, tempo: 110,
    url: "https://music.apple.com/jp/album/1826222543?i=1826222898",
    note:
      "Measured from the official instrumental's 30-second store preview; the sixteen-beat phrase comes round three times with different endings, each read from one pass.",
    sections: [
      ("Main loop", "Bm9:2 D♭7:2 F♯m9:2 Amaj7:2 Dmaj9:2 D♭7:2 F♯m9:2 D♭m7:2"),
      ("Second loop", "Bm9:2 D♭7:2 F♯m7:2 Bm9:1 D♭7:1 Dmaj9:2 D♭7:2 F♯m7:2 C9:2"),
    ]),
]
