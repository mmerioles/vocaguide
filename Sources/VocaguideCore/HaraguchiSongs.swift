/// Made from the study notes described in docs/RESEARCH.md. Best evidence first, then popularity.
let readHaraguchiSongs: [Song] = [
  Song(
    "ホントノ", .haraguchi, .exact, .file, tempo: 190,
    url: "https://vocadb.net/S/535797",
    note:
      "Read from the artist's released MIDI of chords and bass; the bass moves in riffs, and the B♭aug/E♭ chord is E♭ minor with a major seventh; most of the third loop has no bass and is named from its upper notes.",
    sections: [
      ("Main loop", "E♭9:1.5 Am7/C:2 E♭9:2 Am7/C:2.5"),
      ("Second loop", "E♭9:4 Am7:4 B♭9sus4:4 Dm9:4 E♭9:4 D9sus4:4 F♯maj9:4 F9sus4:1.5 B7:2.5"),
      (
        "Second loop, ending",
        "E♭9:4 Am7:4 B♭9sus4:4 Dm9:3 D♭maj7:5 Gm7:1.5 F♯7:2.5 Fm7:4 B♭7(♯9♭13):4"
      ),
      ("Third loop", "E♭m9:4.5 B♭aug:1.5 Gaug:1.5 A♭aug:3.5 E♭m7:1.5 B♭aug/E♭:3.5"),
    ]),
  Song(
    "歌うbot", .haraguchi, .exact, .file, tempo: 100,
    url: "https://vocadb.net/S/619089",
    note:
      "Read from the artist's released chord MIDI; some maj9 chords in the second loop leave out the third, and a middle passage of single broken notes is left out here.",
    sections: [
      ("Main loop", "Am9:2 E♭9sus4:2 Dmaj7:3 A♭9sus4/B♭:1 Am9:2 E♭9sus4:2 Dmaj9:3 F7(♯5):1"),
      (
        "Second loop",
        "Am11:2 A♭maj9:1 E♭7(♯5)/D♭:1 Gmaj9:2 F♯maj9:2 Fmaj9:1 E♭7/B♭:1 Am11:1 Cm7:1 Bm9:1 Dadd9/F♯:1 Fdim7:1 Gaug/E:1"
      ),
      (
        "Second loop, ending",
        "Am11:2 A♭maj9:1 E♭7(♯5)/D♭:1 Gmaj9:2 F♯maj9:2 Fmaj9:1 E♭7/B♭:1 Am11:1 Cm7:1 Bm9:1 E7(♭9):2 Dm7♭5:1"
      ),
      ("Turnaround", "E7:1 E7/A♭:1 A7(♭9):2 Dm/F:2 G6:2 Cmaj9:4"),
    ]),
  Song(
    "ミニ偏", .haraguchi, .exact, .file, tempo: 127,
    url: "https://vocadb.net/S/581839",
    note:
      "Read from the artist's released MIDI of chords and bass; the artist notes that the song has very few chords, so the main loop is only a riff on the notes of B♭m7.",
    sections: [
      ("Main loop", "B♭m7:4"),
      (
        "Second loop",
        "B♭6:2 D♭add9/F:2 F♯6/B♭:2 E♭add9/F:2 E♭maj7/B♭:2 D♭dim7/F:2 C7(♯5)/B♭:2 B♭aug/F:2"
      ),
      ("Third loop", "F/B♭:2 C6:1.5 D♭maj7:2.5 E♭7(♯5)/D♭:2"),
    ]),
  Song(
    "外のヒト", .haraguchi, .exact, .file, tempo: 140,
    url: "https://vocadb.net/S/684830",
    note:
      "Read from the artist's released MIDI of chords and bass; the parts of the song that have only a bass riff and no chords are left out.",
    sections: [
      (
        "Main loop",
        "Am/D:2.5 G7(♯5):0.5 G7(♭9):1.5 Am/D:2 G7(♯5):0.5 G7(♭9):1.5 Am/D:2 G7(♯5):1.5 Gm/C:1 F♯m/B:1 Fm/B♭:2.5 Dm/G:1 A♭m11:2.5 A9sus4:1.5 B♭maj9:2.5 Bm7:0.5 Cmaj7:1 Amaj9/D♭:1.5 Dmaj7:1"
      ),
      (
        "Second loop",
        "E♭maj7:1.5 E9sus4:2.5 E7(♯5)/D:1.5 D♭9sus4:2.5 C9sus4:1.5 E6/B:1.5 C7(♯5)/B♭:1 B♭7(♯5)/A♭:1.5 G:2.5 D♭/F♯:2 Dm:2"
      ),
    ]),
  Song(
    "アコトバ", .haraguchi, .exact, .file, tempo: 125,
    url: "https://vocadb.net/S/560292",
    note:
      "Read from the artist's released MIDI of chords and bass; several F, B♭ and C chords in the first loop replace the third with the fourth, which has no simple name in this list.",
    sections: [
      ("First loop", "F:4 E♭add9:2 F7/E♭:2 Dm:2 G7/B:2 C:4 F:4 B♭:2 F♯/B♭:2 F/A:2 Dm:2 Gm7:2 C:2"),
      ("Second loop", "F:4 F9sus4:4 E♭m9:4 A♭9:2 C7(♯5)/A♭:2"),
      (
        "Main loop",
        "Fadd9/A:1.5 D♭7(♯5)/B:2 B♭maj7:2.5 C7:2 A/D♭:1.5 Dm:2 G9sus4:2.5 C9sus4:1 C7(♯5)/B♭:1"
      ),
      ("Third loop", "F/C:4 C7/E:4 F7/E♭:4 B♭/D:2 Gm/B♭:2 C9sus4:2 C7/B♭:2 A:4 Dm:4 E♭:4"),
      (
        "Fourth loop", "F/B♭:1.5 Am7:2 D9sus4:2 B7:1 Bm7♭5:1.5 F/B♭:1.5 A7(♭9)/D♭:2 Dm7:2 F7/E♭:2.5"
      ),
      (
        "Walk-up",
        "B♭:2.5 A7:2 Dm:0.5 C:0.5 B:2.5 B♭:1 B:1 C:1 D♭m:1 Dm:1 F♯aug/E♭:1 D♭7(♯9)/E:1 Eaug:1"
      ),
    ]),
  Song(
    "ブルーライトマーチ", .haraguchi, .exact, .file, tempo: 130,
    url: "https://vocadb.net/S/667987",
    note:
      "Read from the artist's released chord MIDI; the B♭7 chord has a flat fifth instead of a natural one.",
    sections: [
      ("Main loop", "Bm7:4 B♭7:2.5 B♭aug:1.5 Amaj7:4 F♯7:4 Bm7:4 E6:4 Amaj9:4 Aadd9:2 B9sus4/E:2"),
      ("Main loop, other form", "Bm7:4 B♭7:2.5 B♭aug:1.5 Amaj7:4 F♯7(♯5):4"),
      (
        "Second loop",
        "Bm7:4 Dm7:1.5 E7(♯5)/D:1.5 D7:1 D♭m7:2 C7:2 Bm11:1 E6:1 E♭9:2 Bm7:4 D♭/E:4 Amaj7:6 C7(♯5)/B♭:2"
      ),
      (
        "Third loop",
        "Amaj7:4 F♯7(♯5):4 Bm9:4 E7(♯5)/D:1.5 D9:2.5 F♯aug/D♭:4 F♯7(♭9):2 F♯7:2 Bm7:2 E9:2 B♭7(♭9):2 Amaj7:2"
      ),
    ]),
  Song(
    "人マニア", .haraguchi, .exact, .file, tempo: 150,
    url: "https://vocadb.net/S/520007",
    note:
      "Read from the artist's released MIDI of chords and bass, which the artist describes as built up from the chords because no instrument plays through the whole song; many voicings carry added notes, so several names are the closest simple ones. The fourth loop has no bass in the MIDI and is named from its upper notes. Seven of the first eight bass notes match the published U-FRET chart.",
    sections: [
      (
        "Main loop",
        "F♯9sus4:2 Fm7♭5/B:2 Am:2 C7(♯5)/D:2 F♯9sus4:2 G9/D:2 Adim7:2 Gaug/D:2 F♯9sus4:2 Fm7♭5/B:2 Am:2 C7(♯5)/D:2 F♯9sus4:2 G9/D:2 Adim7:1 A♭dim7:1 Em7♭5/G:1 F7:1"
      ),
      ("Second loop", "Dmaj9:4 Fm:4 Em7:4 A7(♭9):4 Em:4 B♭m6:2 C7(♯9)/E♭:1 Bmaj7/E♭:1 B♭:4 B:4"),
      (
        "Third loop",
        "E9:2 E♭m7:2 Dm7♭5/A:2 D♭dim7:2 Bmaj7:2 B♭7(♯5):2 E♭m11:1.5 B9sus4/E:3.5 Bmaj9/E♭:1 Em7♭5/D:1 A♭7(♯5):1 B♭m7:1 A7(♯5)/D♭:1 Cm7♭5:1 Em6/G:1 A♭9:1.5 Bm7:1 B♭m7:1 Dm7♭5:1 F:1.5 E♭m:2"
      ),
      ("Fourth loop", "E♭maj7:2 A:2 D♭maj9:2 G:2 E♭m7:2 F:2 E:2 F:2 E♭:8"),
    ]),
  Song(
    "イガク", .haraguchi, .clear, .file, tempo: 170,
    url: "https://vocadb.net/S/588814",
    note:
      "Chord tones come from the artist's released chord MIDI and the main loop's roots from the official bass stem; all eight roots of the main loop match the published U-FRET chart. The A9 has no third, Gm and A♭m in the bridge have a major seventh, and the D♭ and E♭m of the other ending are bare fifths and octaves.",
    sections: [
      (
        "Main loop",
        "A♭9sus4:4 Bm9:4 B♭m11:4 A9:4 A♭9sus4:4 B♭7(♯9♭13)/D♭:3 B♭7(♯5)/D:2 E♭m11:4.5 D7(♯5):2.5"
      ),
      (
        "Main loop, other ending",
        "A♭9sus4:4 Bm9:4 B♭m11:4 A9:4 A♭9sus4:4 B♭7(♯9♭13)/D♭:3 B♭7(♯5)/D:2 D♭:2 E♭m:1 D♭:2 E♭m:2"
      ),
      (
        "Bridge",
        "A♭m9:4 Gm:4 F♯9sus4:4 Em7/F:4 F♯7(♯5)/E:4 F7(♯5)/E♭:4 E7(♯5)/D:2 A♭m:2 B♭7(♯5)/A♭:4"
      ),
      ("Break", "A♭maj7:1.5 B7(♯5)/A:1.5 Bm11:1.5 B♭m11:1.5 Gaug:2"),
    ]),
  Song(
    "重ねトマト缶", .haraguchi, .clear, .file, tempo: 140,
    url: "https://vocadb.net/S/777462",
    note:
      "Read from the artist's released chord MIDI; the second loop has no bass in the MIDI, so its roots A♭ and F♯ were measured from the official instrumental, and a bass-riff passage is left out; the F♯ root there is uncertain, and the third loop has no bass and is named from its upper notes.",
    sections: [
      (
        "Main loop",
        "F♯m7:2 A♭m7:2 B♭m7:2 Amaj7:2 B9sus4:2 Cdim7:1 A♭/C:1 D♭9sus4:2 A7(♯5)/G:2 F♯m7:2 A♭m7:2 Amaj7:2 F♯7/B♭:2 Amaj9/B:2 B9sus4:2 E7(♯5)/D:4"
      ),
      ("Second loop", "A♭m7:2 F♯7:2 A:2 Caug:2"),
      ("Third loop", "Eadd9:2 B:2 A♭m:2 A♭:2 D♭m:1 A♭/C:1 Eadd9:1 Cdim7:1"),
    ]),
  Song(
    "放送✴︎", .haraguchi, .clear, .file, tempo: 160,
    url: "https://vocadb.net/S/918240",
    note:
      "Read from the artist's released chord MIDI, with the tempo stated in the artist's readme; the main loop's chord in the MIDI is only a short Gmaj7 stab, and it is called Em9 here because the official bass stem plays a riff centred on E under it. A short passage of broken single notes is left out.",
    sections: [
      ("Main loop", "Em9:13 B♭add9:1 Gaug:2"),
      ("Second loop", "Bm11:4 B♭m7♭5:4 Am7:2 Cmaj7:2 Bm7:2 B♭m7♭5:2 D9sus4:4 E♭aug:4"),
      (
        "Third loop",
        "G/C:2 Bm7:2 E♭dim7:2 Em7:2 Cmaj7:2 G7(♯5)/F:2 E9sus4:1 F7(♯5)/E♭:1 Dm7:2 D♭m7:2 Cm:2 Bm7:1.5 E♭dim7:0.5 E:1 C7(♯5)/B♭:1 Em/A:1 Em7:1 B♭7(♯5)/A♭:1 G7(♯5)/F:1"
      ),
    ]),
  Song(
    "スーパー類", .haraguchi, .clear, .file, tempo: 150,
    url: "https://vocadb.net/S/776112",
    note:
      "Read from the artist's released chord MIDI, which is written at double tempo (300) and is halved here; most roots of the second loop are missing from the MIDI and were measured from the official instrumental.",
    sections: [
      ("Main loop", "D♭maj7/F♯:2 D♭maj9/F:2 Emaj7:4"),
      (
        "Second loop",
        "F♯9sus4:2 A♭m7:2 Amaj9:2 F♯9/B♭:2 B9sus4:4 E7(♯5)/D:1.5 F♯7(♯5)/E:1 B♭7(♯5)/F♯:1.5"
      ),
    ]),
  Song(
    "タイムアウト代替ノイド", .haraguchi, .clear, .file, tempo: 134,
    url: "https://vocadb.net/S/782413",
    note:
      "Chord tones come from the artist's released chord MIDI and the roots from the official bass stem where the two differ; the chords carry many added notes, so the names are the closest simple ones.",
    sections: [
      (
        "Main loop",
        "B♭m9:3 G7(♯9♭13):2 B♭maj7/C:1.5 C7(♭13):1.5 B♭m9:3 Gm11:2.5 F♯maj9:1 F7(♯9♭13):1.5"
      ),
      (
        "Main loop, ending",
        "Cm9:3 A7(♯9♭13):2 Cmaj7/D:1.5 Bmaj7:1 B♭aug:1 Amaj7:1 A♭aug:1 Gmaj7:1.5"
      ),
      ("Second loop", "E♭m11:2 Dm7:2 D♭m11:2 Cm11:2 D♭m9:2 Em9:2 Gm7:2 F♯7:2 Bmaj9:4"),
      ("Third loop", "Emaj7/B♭:2 E♭7(♯5):3 A♭m11:1 A9:1.5 A♭m11:2.5 C9:1.5 D♭9sus4:4.5"),
      (
        "Fourth loop",
        "B♭m11:1.5 E♭7:1 Cm11:0.5 F7:1 B♭m11:1.5 E♭7(♭9):0.5 A♭add9:1 Cm11:1 B♭m11:1.5 E♭7:1 Cm11:1 F♯m6/A:0.5 B♭9sus4:1.5 E♭7(♯5):1 A♭maj9:1 F♯7(♯5)/E:0.5"
      ),
      (
        "Fourth loop, second half",
        "B♭9sus4/E♭:1.5 A♭add9:1 Cm11:1 Fm11:0.5 Dm11:1.5 G7(♭9):1 C6:1 D♭dim7:0.5 B♭m11:1.5 E♭7:1 Cm11:0.5 F9sus4:0.5 B7/A:0.5 B♭m11:1.5 E♭7(♭9):0.5 A♭maj9:1 Fm11:0.5 D♭7(♯5)/B:0.5"
      ),
    ]),
  Song(
    "きゅびずむ", .haraguchi, .rough, .measured, tempo: 185,
    url: "https://vocadb.net/S/658971",
    note:
      "Program reading of the official instrumental linked in the video description; both passages repeat with nearly the same reading, but chord colours are uncertain. On this artist's songs with released MIDI the program got only about half to two thirds of the roots right.",
    sections: [
      ("Main loop", "A♭maj7:3 G7:1.5 Cm7:1.5 D♭7:5 B♭9sus4:4 A♭maj9:4 B♭:2 Gm7:3"),
      ("Second loop", "Gm7:2 F♯7:2 Fm9:4 D♭9:1.5 C9:2 F♯m7:2.5 Gm7:2"),
    ]),
  Song(
    "前ノハナシ", .haraguchi, .rough, .measured, tempo: 180,
    url: "https://vocadb.net/S/741720",
    note:
      "Program reading of the artist's official instrumental; each loop was kept only where the same reading came back when the section repeated. On this artist's songs with released MIDI the program got only about half to two thirds of the roots right.",
    sections: [
      ("Main loop", "Em9:4 Bm:2 C:1 Dmaj9:1 B♭maj7:2 Em9:4 Cmaj7:2"),
      ("Second loop", "Em:10 Fmaj9:4 Em:4 E♭aug:2 B7:1.5 Em:4.5 Fmaj9:4 C:2"),
      ("Third loop", "Fmaj7:2 D7(♯9)/F♯:2 G7:2 C:2 Em7:8"),
    ]),
  Song(
    "良い人", .haraguchi, .rough, .measured, tempo: 125,
    url: "https://vocadb.net/S/781780",
    note:
      "Program reading of the artist's official instrumental; only two passages came back the same when they repeated, so most of the song is not covered. On this artist's songs with released MIDI the program got only about half to two thirds of the roots right.",
    sections: [
      ("Main loop", "F7(♭13):2 Gm11:2 F♯m9:2 B♭9:2"),
      ("Second loop", "F♯maj9:4 Gm11:2 C7:2 B♭m9:4 Am7:4 F♯maj9:4 Fmaj9:2 B9:2"),
    ]),
  Song(
    "テイカー｛低下｝", .haraguchi, .rough, .measured, tempo: 170,
    url: "https://vocadb.net/S/1026899",
    note:
      "Program reading of the one-minute preview on the official osu! artist page, which also states the tempo; both loops repeat, but voice and effects blur the chord colours. On this artist's songs with released MIDI the program got only about half to two thirds of the roots right.",
    sections: [
      ("Main loop", "B♭m9:2 G7:2 Fm9:2 F♯maj9:2"),
      ("Second loop", "A♭maj9:2 Gm11:2 B♭maj9:2 Fm9:2"),
    ]),
  Song(
    "祈りニ愛ヲ", .haraguchi, .rough, .measured, tempo: 183,
    url: "https://vocadb.net/S/875741",
    note:
      "Program reading of the 30-second store preview with a measured tempo; only the B♭maj7 to C9sus4 opening comes back in the preview. On this artist's songs with released MIDI the program got only about half to two thirds of the roots right.",
    sections: [
      ("First passage", "B♭maj7:4 C9sus4:4 C7:6 F:2 Am7:6 B♭maj9:2.5 A7:4.5 Dm7:1 D♭9:2"),
      ("Second passage", "C9sus4:2 Gm9:6 B♭maj9:3 C:2 Cm7:1 F7:2 Dm9:4 C9sus4:2 Cm7:2 F9:4 Gm9:4"),
    ]),
  Song(
    "幽艶", .haraguchi, .rough, .measured, tempo: 180,
    url: "https://vocadb.net/S/937526",
    note:
      "Program reading of the 30-second store preview with a measured tempo; the two readings agree well, but nothing repeats within the preview, so it is rough. On this artist's songs with released MIDI the program got only about half to two thirds of the roots right.",
    sections: [
      ("First passage", "Fmaj9:4 E7(♯9♭13):4 Am9:2 Emaj7:6"),
      (
        "Second passage",
        "Emaj9:2 E♭m11:2 E♭9sus4:2 D7(♯9♭13):2 D♭7:2 D♭m7:2 C7(♭9):2 B6:4 B♭m7:3 Amaj9:3 A♭m7:4 D♭9sus4:2 D7(♯9♭13):2"
      ),
    ]),
  Song(
    "本来のサル", .haraguchi, .rough, .measured, tempo: 185,
    url: "https://vocadb.net/S/614618",
    note:
      "Program reading of the 30-second store preview with a measured tempo; the falling line C, B, B♭ appears twice. On this artist's songs with released MIDI the program got only about half to two thirds of the roots right.",
    sections: [
      ("Main loop", "C9sus4:4 Bmaj7:4 B♭9sus4:4 B♭:4")
    ]),
]
