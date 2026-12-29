/// Made from the study notes described in docs/RESEARCH.md. Best evidence first, then popularity.
let readNihoshikaSongs: [Song] = [
  Song(
    "アガリ症", .nihoshika, .clear, .measured, tempo: 104,
    url: "https://vocadb.net/S/631976",
    note:
      "Worked out from the artist's own instrumental and a short official preview with the voice. The bass often moves a little before the chord. Watch the step down from F♯m through Fm to E. The recording is crowded here, so the exact chord hits are less certain than the chords.",
    sections: [
      (
        "Main loop (intro, verse)",
        "Dmaj9:2 D♭7(♭13):2 F♯m9:2 Fm7:1 E7:1 Dmaj7:2 D♭7:2 F♯m9:4 Bm7:2 D♭7(♭13):2 F♯m7:2 Fm7:1 Em7♭5:1 Dmaj7:2 D♭7:2 F♯m7:2 Em9:1 D♭7(♭9):1"
      ),
      (
        "Sung section",
        "Dmaj9:2 D♭7(♭13):2 F♯m9:2 Fm7:1 E9sus4:1 Dmaj7:2 D♭7:2 F♯m9:4 Dmaj9:2 D♭7(♭13):2 B9sus4:2 D♭7:2 F♯m9:2 D♭aug/E♭:2 Dmaj9:2 D♭7(♭13):2"
      ),
    ]),
  Song(
    "没", .nihoshika, .clear, .measured, tempo: 131,
    url: "https://vocadb.net/S/442792",
    note:
      "Worked out from the artist's own instrumental and a short official preview with the voice. The sung part sits a half step higher than the opening loop and rocks between D♭7, F♯m and a B minor colour over a D bass.",
    sections: [
      ("First loop", "C6:2 D6:1.5 E7:2.5 D7:2 C6:2 Bm7:2 Em7:2 D9sus4:2"),
      (
        "Sung section",
        "D7/C:4 Bm9/D:4 D♭7:2 F♯m9:1.5 F♯m7/E:0.5 Bm9/D:4 D♭7:2 F♯m9:1.5 F♯m7/E:0.5 Bm9/D:4 D♭7:2 F♯m9:1.5 F♯m7/E:0.5 Bm9/D:4"
      ),
      (
        "Sung section, second time",
        "D♭7(♯9♭13):4 Bm9/D:4 D♭7:2 F♯m9:1.5 F♯m7/E:0.5 Bm9/D:4 D♭7:2 F♯m9:1.5 F♯m7/E:0.5 Bm9/D:4 D♭7:2 F♯m9:1.5 F♯m7/E:0.5 Bm9/D:4"
      ),
    ]),
  Song(
    "猫になって現実逃避でもするか。", .nihoshika, .clear, .measured, tempo: 146,
    url: "https://vocadb.net/S/455670",
    note:
      "Worked out from the artist's own instrumental and a short official preview with the voice. The sung part keeps the main loop's Fm9 and G7 but moves twice as fast.",
    sections: [
      ("Main loop", "Fm9:4 G7:4 Cm7:8 Fm9:4 G7:4 Cm7:8"),
      (
        "Sung section",
        "Fm9:2 G7:2 Cm7:2 F7/A:2 A♭6:2 G7:2 Cm7:2 F7/C:2 Fm9:2 G7:2 Cmaj9:2 A7:2 Fm7:2 G7:2 Cm7:4"
      ),
    ]),
  Song(
    "完璧主義", .nihoshika, .clear, .measured, tempo: 168,
    url: "https://vocadb.net/S/406824",
    note:
      "Worked out from the artist's own instrumental and an official preview with the voice. The whole piece is one four-bar loop. Only the end of the loop changes: sometimes D7, sometimes C7. The recording is crowded here, so the exact chord hits are less certain than the chords.",
    sections: [
      (
        "Main loop, first time",
        "E♭maj7:4 D7(♭13):4 Cm9:2 Dm7:2 G7:3 D7(♭13):1 E♭maj7:4 D7(♭13):4 Cm9:2 Dm7:2 G7:2 C7:1 C9sus4:1"
      ),
      (
        "Main loop, second time",
        "E♭maj7:4 D7:4 Cm9:2 D7:2 G7:3 D7(♭13):1 E♭maj7:4 D7(♭13):4 Cm9:2 Dm7:2 G7:2 C7:1 C9sus4:1"
      ),
    ]),
  Song(
    "罪悪感と矛盾な自我と共に", .nihoshika, .clear, .measured, tempo: 110,
    url: "https://vocadb.net/S/462795",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. The first two loops come from the instrumental preview and have no singing.",
    sections: [
      ("Main loop", "Fm9:2 G7:2 Cm9:2 B♭9sus4:2 A♭maj7:2 G7:2 Cm9:2 G7(♭13):2"),
      ("Second loop", "Fm9:2 G7:2 Cm9:2 B♭9sus4:2 A♭maj7:2 G7:2 Cm9:3 B♭add9:1"),
      ("Sung loop", "Fm9:2 Gm7:2 Cm7:2 F7:1 B♭7:1 Am7♭5:2 A♭maj7:2 G7:2 Cm7:2"),
      ("Sung loop, second time", "Fm9:2 Gm7:2 Cm7:2 F7:1 B♭7:1 Am7♭5:2 A♭maj7:2 G7:2 Cm7:2"),
    ]),
  Song(
    "かくしごと", .nihoshika, .clear, .measured, tempo: 110,
    url: "https://vocadb.net/S/502281",
    note:
      "Worked out from the artist's own instrumental and a short official preview with the voice. The G7 chords carry extra tense notes that lean back to C minor. The rhythm swings.",
    sections: [
      (
        "Lead-in to the main loop",
        "Fm9:2 G7(♯9♭13):2 Cm7:1 Bm7:1 B♭m9:1 G7(♯9♭13):1 G7(♯9♭13):4 Cm7:4"
      ),
      (
        "Main loop, sung",
        "Fm9:2 G7(♯9♭13):2 Cm7:2 Gm7:1 G7(♭13):1 Fm9:2 G7(♭13):2 Cm7:2 G7(♯9♭13):2 Fm9:2 Gm7:1 G7(♯9♭13):1 Cm7:1 D7:1 Gm7:1 G7(♭13):1 Fm9:2 G7(♯9♭13):2 Cm7:2 G7:2"
      ),
    ]),
  Song(
    "なりたい不具合バスタイム", .nihoshika, .clear, .measured, tempo: 171,
    url: "https://vocadb.net/S/537598",
    note:
      "Worked out from the artist's own instrumental and a short official preview with the voice. Almost every chord comes in half a beat before you expect it. The song starts in D♭ minor and drops a half step to C minor. Bars are counted from the first bar line, which comes two beats after the file starts.",
    sections: [
      (
        "First loop, in D♭ minor",
        "F♯m9:1.5 A♭7:2 D♭m9:2 D♭m7/B:2 F♯m9:2 A♭7:2 D♭m9:2 Bm9:1.5 E9sus4:1 F♯m9:1.5 A♭7:2 D♭m9:2 D♭m7/B:2 F♯m9:2 A♭7:2 D♭m9:4.5"
      ),
      (
        "Second loop, in C minor",
        "Fm9:1.5 G7:2 Cm7:2 Cm7/B♭:2 Fm9:2 G7:2 Cm7:2 B♭m9:1.5 E♭9sus4:1 Fm9:1.5 G7:2 Cm7:2 Cm7/B♭:2 Fm9:2 G7:2 Fm9:2 G7:2.5"
      ),
      (
        "Second loop, next time",
        "Fm9:1.5 G7:2 Cm7:2 Cm7/B♭:2 Fm9:2 G7:2 Cm7:2 B♭m9:1.5 E♭9sus4:1 Fm9:1.5 G7:2 Cm7:2 B♭m:2 Fm9:2 G7:2 Cm:4.5"
      ),
    ]),
  Song(
    "レイトネス", .nihoshika, .rough, .measured, tempo: 151,
    url: "https://vocadb.net/S/683506",
    note:
      "Worked out from the artist's own instrumental, which has no drums, and a short official preview with the voice. The bass reaches each new chord a little early, so listen to it leading the way. Bars are counted from the first bar line, which comes one beat after the file starts. The recording is crowded here, so the exact chord hits are less certain than the chords.",
    sections: [
      ("Main loop", "A♭maj7:2 G7:2 Cm7:2 Am7:2 A♭maj7:2 G7:2 Cm7:2 Am7:2"),
      ("Sung section", "A♭maj7:2 G7:2 Cm7:4 A♭maj7:2 G7:2 E♭m6/F♯:2 Fm7:2"),
      (
        "Sung section, long phrase",
        "G7:2 Cm7:2 Fm9:2 G7:2 Am7♭5:2 E♭7:2 Fm9:2 G7:2 Cm7:2 Am7♭5:2 Dm7♭5:2 D♭m9:2 C9sus4:2 Bm7♭5:1 A♭7/F♯:1 Fm9:2 G7:2"
      ),
    ]),
  Song(
    "囚囚がつかない", .nihoshika, .rough, .measured, tempo: 155,
    url: "https://vocadb.net/S/782379",
    note:
      "Worked out from the artist's own instrumental. The bass often walks between the chords, so follow it to hear where each change is going.",
    sections: [
      (
        "Main loop",
        "Bm9:4 Em7:1 D:1 F♯7(♭13)/B♭:2 Bm9:4 Em7:1 D:1 F♯7(♭13):2 Bm9:4 Em7:1 D:1 F♯7(♭13)/B♭:2 Bm9:4 Em7:1 D:1 F♯7(♭13):2"
      ),
      ("Second loop", "E9sus4:2 F♯m7:2 Bm9:2 F♯7/B♭:2 Gmaj9:2 F♯m7:1 Dmaj7:1 Bm9:2 E♭m7♭5:1 E♭7:1"),
    ]),
  Song(
    "いえない", .nihoshika, .rough, .measured, tempo: 145,
    url: "https://vocadb.net/S/776375",
    note:
      "Worked out from the artist's own instrumental and a short official preview with the voice. Watch for the B♭ and B in the bass that lead into the next chord. The rhythm swings. Bars are counted from the first bar line, which comes one beat after the file starts.",
    sections: [
      ("Main loop", "Cm9:2 A♭maj9:2 Fm7:2 Gm7:2"),
      (
        "Sung section",
        "Dm7:1 F9:3 B♭maj7:1 Gm7:3 Fm7:2 Gm7:2 Cm9:3 B♭6:1 D7:2 G7:2 Cm7:3 Cm/B:1 A♭maj7:2 G7:2 Cm9:2 E♭9:2"
      ),
      ("Later loop", "Cm9:3 Cm/B:1 A♭maj7:2 G7:2 Cm9:2 E♭9:2 Dm7:2 D♭7:2"),
    ]),
  Song(
    "着包み", .nihoshika, .rough, .measured, tempo: 110,
    url: "https://vocadb.net/S/408078",
    note:
      "Worked out from the artist's own instrumental and a short official preview with the voice. In the sung part the B chord turns major, which brightens the song. The recording is crowded here, so the exact chord hits are less certain than the chords.",
    sections: [
      (
        "Main loop",
        "Gmaj9:2 F♯7(♭13):1.5 Bm9:2.5 F♯7(♭13):2 Em9:2 F♯7(♭13):1.5 Bm9:4.5 Gmaj9:2 F♯7(♭13):2 Bm7:2 F♯7(♭13):2 Em9:2 F♯7(♭13):1.5 Bm9:4.5"
      ),
      (
        "Sung section",
        "Em9:2 F♯7(♭13):2 Gmaj7:2 F♯7(♭13):2 B9:4 Em9:2 F♯7(♭13):2 B:2.5 B9:1.5 Gmaj7:2 F♯7(♭13):2 B9:4 Em9:2 F♯7(♭13):2"
      ),
    ]),
  Song(
    "不安", .nihoshika, .rough, .measured, tempo: 174,
    url: "https://vocadb.net/S/406178",
    note:
      "Worked out from the artist's own instrumental and a short official preview with the voice. The long B chord often leaves out its third, so it sounds neither major nor minor. The recording is crowded here, so the exact chord hits are less certain than the chords.",
    sections: [
      ("Main loop", "Gmaj7:4 F♯m7:4 B9sus4:6 F♯7(♭13):2 Gmaj7:4 F♯m7:4 B9sus4:6 F♯m7:2"),
      (
        "Sung section",
        "Em9:2 F♯7(♭13):2 Bm9:3 F♯7(♭13):1 Em6/G:2 Em9/G:2 F♯7(♭13):4 B9sus4:7 F♯7(♭13):1 Gmaj7:2 F♯7(♭13):2 Bm9:3 F♯7(♭13):1"
      ),
      ("Sung section, second half", "Gmaj7:2 F♯7(♭13):2 Bm9:3 F♯7(♭13):1 Em6:4 F♯7(♭13):4"),
    ]),
  Song(
    "夜の自販機", .nihoshika, .rough, .measured, tempo: 174,
    url: "https://vocadb.net/S/377775",
    note:
      "Worked out from the artist's own instrumental and a short official preview with the voice. Most chords come in half a beat early, and that push is part of the groove, so it is written that way here.",
    sections: [
      (
        "Sung section",
        "Bm7:1.5 D♭7(♭13)/F:2 Dmaj9:2 F♯m9:1.5 E9sus4:1 Dmaj7:1.5 D♭7(♭13):2 F♯m7/E:1.5 E6:0.5 Amaj7:1.5 F♯7(♯9):1 Bm7:1.5 E6:2 E♭m7:2 F♯m7:1.5 D♭7:1 Bm7:1.5 Eadd9/A♭:2 F♯m9:2.5 A:2"
      ),
      (
        "Sung section, second half",
        "Bm9:1.5 D♭7(♭13)/F:2 A6:2 F♯m9:1.5 E9sus4:1 E9/D:1.5 D♭7:2 E9sus4:1.5 E6:0.5 Amaj7:1.5 A6:1 Bm9:1.5 E6:2 E♭m7:2 A♭m7:1.5 D♭:1 Bm9:1.5 Eadd9:2 F♯m7:2.5 A6:2"
      ),
    ]),
  Song(
    "常日頃から", .nihoshika, .rough, .measured, tempo: 105,
    url: "https://vocadb.net/S/644034",
    note:
      "Worked out from the artist's own instrumental. The bass walks down D, D♭, C into the C minor chord, which is the hook of the main loop. The rhythm swings. Bars are counted from the first bar line, which comes one beat after the file starts.",
    sections: [
      ("Main loop", "Fm9:2 Gm7:1 G7:1 Dm7:1 E♭7/D♭:1 Cm7:2 Fm9:2 Gm7:1 G7:1 Dm7:1 E♭7/D♭:1 Cm7:2"),
      (
        "Second loop",
        "Fm7:2 Cm7:2 Gm7:2 Am7♭5:2 B♭7/A♭:1 E♭7/D♭:1 Cm7:2 Gm7:2 Cm7:1 G7(♯9♭13):1 Dm7:1 Fm7:1 Cm7:2 Gm7:2 Cm7:2 Fm7:2 G7:2 Cm7:3 C9/E:1"
      ),
    ]),
  Song(
    "最期で最後", .nihoshika, .rough, .measured, tempo: 138,
    url: "https://vocadb.net/S/462794",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. The recording is crowded here, so the exact chord hits are less certain than the chords.",
    sections: [
      ("Main loop", "Gm9:3 Daug:1 Cm9:2 D7:2 Gm9:3 Daug:1 Cm9:2 D7:2"),
      ("Main loop, second time", "Gm9:3 Daug:1 Cm9:2 D7:2 Gm9:3 Daug:1 Cm9:2 D7:2"),
    ]),
  Song(
    "現在心行形", .nihoshika, .rough, .measured, tempo: 124,
    url: "https://vocadb.net/S/541761",
    note:
      "The chords, bass and tune are measured from official recordings, so a few notes may be off. The tune in the bridge sits very low, so it may be a backing voice and not the main one.",
    sections: [
      (
        "Verse",
        "G7:2 Dm7♭5:2 G7:2 Cm7:2 A9sus4:2 Fm7:2 G7:2 C9sus4:2 E♭dim7:2 Dm7♭5:2 G7:2 Cm7:2 A9sus4:2 Fm7:2 G7:2 C9sus4:2"
      ),
      ("Bridge", "Dm11:2 Cm9:2 Am7:2 A♭maj9:2 Dm11:2 Cm9:2 B♭m9:2 Fm:1 E7(♯5):1"),
      ("Main loop", "Dm11:2 Cm9:2 Am7:2 A♭add9:2 Dm11:2 Cm9:2 Am7:2 A♭add9:2"),
      ("Second loop", "G7:2 Cm:3 B♭aug:1 A♭6:2 G7:2 Cm:3 B♭aug:1 A♭6:2"),
    ]),
  Song(
    "脆弱性", .nihoshika, .rough, .measured, tempo: 130,
    url: "https://vocadb.net/S/434242",
    note:
      "Worked out from the artist's own instrumental and a short official preview with the voice. The first F chord of each phrase is minor or open and the next one is major, so listen for that switch. The rhythm swings.",
    sections: [
      (
        "Main loop",
        "Fm7:2 Cm7:1 F7:1 D♭maj7:1.5 C7:1 C7/F:1.5 Fm7:2 Cm7:1 F7:1 D♭maj7:1.5 C7:1 C7/F:1 Fm7:0.5"
      ),
      (
        "Sung section",
        "F9sus4:1 Fm7:1 Cm7:1 F7:1 D♭maj7:1.5 C7:1 C7/F:1 F:0.5 F:2 Cm7:1 Fm9:1 D♭maj7:1.5 Cm7:1 F9sus4:1.5 F9sus4:1 Fm7:1 Cm7:1 F7:1 D♭maj7:1.5 C7:1 C7/F:1 F:0.5 F:2 Cm7:1 Fm9:1 D♭maj7:1.5 Cm7:1 F9sus4:1.5"
      ),
    ]),
  Song(
    "怪段", .nihoshika, .rough, .measured, tempo: 120,
    url: "https://vocadb.net/S/647339",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. The break has no singing. The recording is crowded here, so the exact chord hits are less certain than the chords.",
    sections: [
      ("Verse", "Fm9:2 G7:2 Cm9:2 A9sus4:2 A♭maj9:2 G7(♭9):2 Cm7:2.5 B♭add9:1.5"),
      ("Verse, second half", "Fm9:2 G7:2 Cm9:1 Bm7:1 A9sus4:2 A♭maj9:2 G7(♭9):2 C9:4"),
      ("Break", "Cm9:2 Fm9:2 G:2 Cm9:2 A♭maj9:2 Fm9:2 G:2 Cm9:2"),
    ]),
  Song(
    "8月3X日", .nihoshika, .rough, .measured, tempo: 190,
    url: "https://vocadb.net/S/807703",
    note:
      "The chords, bass and tune are measured from official recordings, so a few notes may be off. The recording is tuned about a quarter tone low, so it sounds slightly under these notes. The tune is less certain than in the other songs.",
    sections: [
      ("Chorus", "Cm9:4 D7(♭9):4 Gm7:4 Gm7/F:4 E♭maj7:2 D7(♭9):6 Gm:2 B♭:6"),
      ("Chorus, second half", "Cm9:4 D7(♭9):4 E♭maj9:2 D7:2 Gm7:4"),
      ("Second loop", "Cm9:4 D7(♭9):4 Gm9:2 F♯m7:2 Fm7:2 E9sus4:2"),
    ]),
  Song(
    "7月6日", .nihoshika, .rough, .measured, tempo: 103.5,
    url: "https://vocadb.net/S/647521",
    note:
      "The chords, bass and tune are measured from official recordings, so a few notes may be off. The bass slides between notes, and the sung part has fast runs that step through every key.",
    sections: [
      ("Sung part", "F9:2 Am7:2 D7(♭13):2 Gm7:2 F9:2 E♭maj9:4 Cm7:2"),
      ("Main loop", "F9:2 Cm9:2 D7(♭9):2 Gm7:2 F9:2 Cm9:2 D7(♭9):2 Gm7:2"),
    ]),
  Song(
    "灰桜色", .nihoshika, .rough, .measured, tempo: 200,
    url: "https://vocadb.net/S/693741",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. You can also count it at half the speed, 100.",
    sections: [
      ("Main loop", "Gm:4 G9:2 A♭9:2 Cm9:4 Dm7:2 D7:2"),
      ("Second loop", "Gm:4 G9:4 Cm9:4 Dm7:2 D7:2"),
      ("Third loop", "Dm7:4 Cm9:4 Dm7:4 E♭maj7:4"),
    ]),
  Song(
    "一分間だけください", .nihoshika, .rough, .measured, tempo: 170,
    url: "https://vocadb.net/S/619865",
    note:
      "The chords, bass and tune are measured from official recordings, so a few notes may be off. Changes come quickly at this speed, so practise it slowly first.",
    sections: [
      ("Verse", "E♭maj9:4 E♭maj7:2 F9sus4:2 E♭maj9:4 C9:2 D7(♯9♭13):2"),
      ("Main loop", "E♭maj7:2 D7:2 Gm7:2 F6:2 E♭maj7:2 D7:2 Gm7:2 B♭6:2"),
      ("Main loop, higher melody", "E♭maj7:2 D7:2 Gm7:2 F9sus4:2 E♭maj7:2 D7:2 Gm7:2 B♭maj7:2"),
    ]),
  Song(
    "完全に不完全", .nihoshika, .rough, .measured, tempo: 173,
    url: "https://vocadb.net/S/807705",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. The first loop repeats every seven beats, so its start moves against the usual count of four; both loops start in the middle of a counted bar.",
    sections: [
      (
        "Seven-beat loop",
        "F♯m7:2.5 Bm9:1 Dmaj7:2 D♭9sus4:1.5 F♯m7:2.5 Bm9:1 Dmaj7:2 D♭9sus4:1.5 F♯m7:2.5 Bm9:1 Dmaj7:2 D♭9sus4:1.5 F♯m7:2.5 Bm9:1 Dmaj7:2 D♭9sus4:1.5"
      ),
      ("Eight-beat loop", "Bm9:1 Dmaj7:2 D♭9sus4:2.5 F♯m7:2.5 Bm9:1 Dmaj7:2 D♭9sus4:2.5 F♯m7:2.5"),
    ]),
  Song(
    "上手くいかない", .nihoshika, .rough, .measured, tempo: 140,
    url: "https://vocadb.net/S/543905",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off.",
    sections: [
      ("Main loop", "Cm9:2 Dm7:2 Gm7:4 Gm7:2 B♭6:2 Cm7:2 Dm7:2"),
      ("Second loop", "Cm9:2 Dm7:2 Gm7:2 F6:2 Cm9:2 Dm7:2 Gm9:2 B♭maj9:2"),
      ("Third loop", "Cm9:2 Dm7:2 Gm9:2 Gm7:2 Cm9:2 Dm7:2 Gm9:2 B♭maj9:2"),
    ]),
  Song(
    "最近やな夢を見ます", .nihoshika, .rough, .measured, tempo: 132.5,
    url: "https://vocadb.net/S/629890",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. The bass is hard to make out in a few bars, so it has gaps.",
    sections: [
      ("Main loop", "Em9:2 F♯7:2 Bm9:2 F♯7:2 Gmaj7:2 F♯7:2 Em9:2 F♯7:2"),
      ("Second loop", "Em9:2 F♯7:2 Bm9:4 Em9:2 F♯7:2 Em9:2 F♯7(♭9):2"),
    ]),
  Song(
    "生気地なし", .nihoshika, .rough, .measured, tempo: 135,
    url: "https://vocadb.net/S/647340",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. The end of the main loop changes a little each time.",
    sections: [
      ("Main loop", "Cm9:2 G7/D:2 A♭maj9:1 G7:1.5 Cm9:3.5 G7(♭13):2 Fm7:1 Cm7/G:1 Cm9:2"),
      ("Second loop", "Cm9:4 Fm9:2 Gm7:2 Cm9:4"),
    ]),
  Song(
    "成仏できない", .nihoshika, .rough, .measured, tempo: 200,
    url: "https://vocadb.net/S/546053",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. You can also count it at half the speed, 100.",
    sections: [
      (
        "Main loop",
        "Fm9:4 G7:4 Cm7:2 E♭6:2 B♭6:2 G7(♯5)/B:2 Fm9:4 G7:4 Cm7:2 E♭6:2 B♭6:2 G7(♯5)/B:2"
      ),
      ("Second loop", "Fm9:4 G7(♭13):4 Fm9:4 G7(♭13):4 A♭maj9:4 G7:4 Cm7:2 E♭6:2 B♭6:2 G7(♯5)/B:2"),
    ]),
  Song(
    "10,000", .nihoshika, .rough, .measured, tempo: 130,
    url: "https://vocadb.net/S/535805",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. The tune jumps up and down a lot, and the jumps come back the same way later in the loop.",
    sections: [
      (
        "Main loop",
        "Dmaj7:2 D♭7:2 F♯m7:2 Am6:2 Bm7:2 E9:2 B♭m7:2 Dmaj7:2 Bm7:2 D♭7:2 F♯m7:3 E6:1 Bm7:2 D♭7:2 F♯m7:4"
      )
    ]),
  Song(
    "なんで食べちゃったんだろ", .nihoshika, .rough, .measured, tempo: 115,
    url: "https://vocadb.net/S/807702",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. The D7 is unclear: both a plain and a sharp third show up.",
    sections: [
      ("Main loop", "E♭maj7:2 D7(♯9♭13):2 Gm7:2 Am11:1 B♭maj7:0.5 Dm7:0.5 Cm9:2 Dm7:2 Gm9:2 B9:2")
    ]),
  Song(
    "アンハッピーバースデイ", .nihoshika, .rough, .measured, tempo: 105,
    url: "https://vocadb.net/S/629888",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. Only a few chord hits could be measured in the second loop, so follow the bass there.",
    sections: [
      ("Main loop", "Fm7:2 G7:2 Cm:2 B♭add9:2 A♭7:2 G7:2 Cm:1.5 B♭add9:1.5 G7:1"),
      ("Second loop", "Fm7:2 G7:2 Cm:2 B♭add9:2 A♭7:2 G7:2 Fm7:2 G7:2"),
    ]),
  Song(
    "あの小鳥のように", .nihoshika, .rough, .measured, tempo: 180,
    url: "https://vocadb.net/S/570924",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off.",
    sections: [
      ("Opening", "E♭9:4 Dmaj9:2 B7/A:1 A♭m7:1 G9:4 Em9:4"),
      (
        "Main loop",
        "A6:4 Bm7:4 Dmaj9:2 D♭7(♭13):2 Em9:2 E7:2 A6:4 Bm7:2 B♭7(♭13):2 Am7:2 E♭7(♯9):2 Em9:2 E7:2"
      ),
      ("Second loop", "F♯m7:2 A6/D♭:2 Bm7:2 B7:2 Dmaj9:2 D♭7(♭13):2 Em9:2 E7:2"),
    ]),
  Song(
    "イ存症", .nihoshika, .rough, .measured, tempo: 110,
    url: "https://music.apple.com/jp/album/1826222543?i=1826222898",
    note:
      "The chords, bass and tune are measured from the 30-second store previews, so a few notes may be off. The tune of the second loop could not be read well enough, so it is left out.",
    sections: [
      ("Main loop", "Bm9:2 D♭7:2 F♯m9:1 F7(♯5):1 E6:1 Amaj7:1 Dmaj9:2 D♭7:2 F♯m9:2 D♭m7:2"),
      ("Second loop", "Bm9:2 D♭7:2 F♯m7:2 Bm9:1 D♭7(♭13):1 Dmaj9:2 D♭7:2 F♯m7:2 C9:2"),
    ]),
]
