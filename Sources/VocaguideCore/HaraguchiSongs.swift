/// Made from the study notes described in docs/RESEARCH.md. Best evidence first, then popularity.
let readHaraguchiSongs: [Song] = [
  Song(
    "ホントノ", .haraguchi, .exact, .file, tempo: 190,
    url: "https://vocadb.net/S/535797",
    note:
      "Chords, bass and sung melody are the notes the artist released. In the verse the bass plays a riff under two short chords; in the chorus every chord is struck twice, on beat 1 and on the 'and' of beat 2.",
    sections: [
      ("Verse", "E♭9:1.5 Am7/C:2 E♭9:2 Am7/C:2.5 E♭9:1.5 Am7/C:2 E♭9:2 Am7/C:2.5"),
      ("Chorus", "E♭9:4 Am7:4 B♭9sus4:4 Dm9:4 E♭9:4 D9sus4:4 F♯maj9:4 F9sus4:1.5 B7:2.5"),
      (
        "Chorus, second half",
        "E♭9:4 Am7:4 B♭9sus4:4 Dm9:3 D♭maj7:5 Gm7:1.5 F♯7:2.5 Fm7:4 B♭7(♯9♭13):4"
      ),
    ]),
  Song(
    "歌うbot", .haraguchi, .exact, .file, tempo: 100,
    url: "https://vocadb.net/S/619089",
    note:
      "Chords, bass and sung melody are the notes the artist released. The verse chords are very short stabs; in the chorus the chord changes on almost every beat. The Em in the chorus has a major seventh.",
    sections: [
      (
        "Verse",
        "Am9:2 E♭9sus4:2 Dmaj7:2 Dmaj7/G:1 A♭9sus4/B♭:1 Am9:2 E♭9sus4:2 Dmaj9:2 Dmaj7/G:1 F7(♯5)/E♭:1 Am9:2 E♭9sus4:2 Dmaj7:2 Dmaj7/G:1 A♭9sus4/B♭:1 Am9:2 E♭9sus4:2 Dmaj9:2 Dmaj7/G:1 F7(♯5)/E♭:1"
      ),
      (
        "Chorus",
        "Am9:1 D9sus4:1 A♭maj9:1 E♭7(♯5)/D♭:1 Gmaj9:1 D7/C:1 F♯maj9:2 Fmaj9:1 E♭7/B♭:1 Am11:1 Cm7:1 Bm9:1 Dadd9/F♯:1 Fdim7:1 Em:1 Am9:1 D9sus4:1 A♭maj9:1 E♭7(♯5)/D♭:1 Gmaj9:1 D7/C:1 F♯maj9:2 Fmaj9:1 E♭7/B♭:1 Am11:1 Cm7:1 Bm9:1 E7(♭9):2 Dm7♭5:1"
      ),
      (
        "Chorus, second half",
        "Am9:2 D7(♯5):2 Bm7:1 E9sus4:1 E♭9sus4:2 E7(♯5)/D:1 A7(♭9):1 G9sus4:1 E7(♭9)/D:1 Gm/C:1 Gm:1 E♭7(♯9)/F♯:1 E♭7:1 Dm7:2 Gaug:2 Em7:1 E7/A♭:1 A7(♭9):2 Dm/F:2 G6:2 Cmaj9:4"
      ),
    ]),
  Song(
    "ミニ偏", .haraguchi, .exact, .file, tempo: 127,
    url: "https://vocadb.net/S/581839",
    note:
      "Chords, bass and sung melody are the notes the artist released. The artist says this song has very few chords: the verse is only a riff on the notes of B♭m7, written here in the chord part, and the last bar of the chorus is only a root-note run.",
    sections: [
      ("Verse", "B♭m7:24 D♭:4 E♭:2 D♭/F:2"),
      ("Break", "B♭maj9:2 C6:1.5 D♭maj7:2.5 E♭7(♯5)/D♭:2 B♭maj9:2 C6:1.5 D♭maj7:2.5 E♭:2"),
      (
        "Chorus",
        "B♭6:2 D♭add9/F:2 E♭m7/B♭:2 E♭add9/F:2 E♭maj7/B♭:2 D♭dim7/F:2 C7(♯5)/B♭:2 B♭aug/F:2 B♭6:2 D♭add9/F:2 E♭m7/B♭:2 E♭add9/F:2 E♭maj7/B♭:2 D♭dim7/F:2 D♭:2 E♭:2"
      ),
    ]),
  Song(
    "外のヒト", .haraguchi, .exact, .file, tempo: 140,
    url: "https://vocadb.net/S/684830",
    note:
      "Chords, bass and sung melody are the notes the artist released. In the chorus each chord is struck two or three times in a 'long, long, short' pattern, and the last bar has only single notes in octaves.",
    sections: [
      (
        "Pre-chorus",
        "Am/D:2 G7(♯5):1 G7(♭9):1 Am/D:2 G7(♯5):1 G7(♭9):1 Am/D:2 G7(♯5):2 Gm/C:1 F♯m/B:1 Fm/B♭:2"
      ),
      (
        "Chorus",
        "Dm/G:1.5 A♭m11:2.5 A9sus4:1.5 B♭maj9:2.5 Bm7:0.5 Cmaj7:1 Amaj9/D♭:1.5 Dmaj7:1 E♭maj7:1.5 E9sus4:2.5 E7(♯5)/D:1.5 D♭9sus4:2.5 C9sus4:1.5 E6/B:1.5 C7(♯5)/B♭:1 B♭7(♯5)/A♭:1.5 G:2.5 D♭/F♯:1 D♭:1 Dm:2"
      ),
      ("Second verse", "B♭maj7:4 Bm7♭5:4 B♭:4 Bm7♭5:4 B♭maj7:4 Bm7♭5:4 B♭:4 Bm7♭5:4"),
    ]),
  Song(
    "アコトバ", .haraguchi, .exact, .file, tempo: 125,
    url: "https://vocadb.net/S/560292",
    note:
      "Chords, bass and sung melody are the notes the artist released. Several F, B♭ and C chords in the verse replace the third with the fourth, which has no simple name in this list; D♭m and E♭m in the pre-chorus have a major seventh.",
    sections: [
      ("Verse", "F:4 E♭add9:2 F7/E♭:2 Dm:2 G7/B:2 C:4 F:4 B♭:2 F♯/B♭:2 F/A:2 Dm:2 Gm7:2 C:2"),
      (
        "Pre-chorus",
        "B♭:2 A7:2 Dm:1 C:0.5 Badd9:2.5 B♭:1 B:1 C:1 D♭m:1 Dm:1 E♭m:1 D♭7(♯9)/E:1 Eaug:1"
      ),
      (
        "Chorus",
        "Fadd9/A:1.5 D♭7(♯5)/B:2 B♭maj7:2.5 C7:2 A/D♭:1.5 Dm:2 G9sus4:2.5 C9sus4:1 C7(♯5)/B♭:1 Fadd9/A:1.5 D♭7(♯5)/B:2 B♭maj7:2.5 C7:2 A/D♭:1.5 Dm:2 G9sus4:2.5 C9sus4:1 C7(♯5)/B♭:1"
      ),
      ("Bridge", "C7/E:4 F7/E♭:4 B♭/D:2 Gm/B♭:2 C9sus4:2 C7/B♭:2 A:4 Dm:4 E♭:4 C9sus4:2 C:2"),
    ]),
  Song(
    "ブルーライトマーチ", .haraguchi, .exact, .file, tempo: 130,
    url: "https://vocadb.net/S/667987",
    note:
      "Chords, bass and sung melody are the notes the artist released. The B♭7 in the verse has a flattened fifth. The verse chords are short and mostly off the beat, while the chorus chords are held longer.",
    sections: [
      ("Verse", "Bm7:4 B♭7:2.5 B♭aug:1.5 Amaj7:4 F♯7:4 Bm7:4 B♭7:2.5 B♭aug:1.5 Amaj7:4 F♯7(♯5):4"),
      ("Verse, second half", "Bm7:4 B♭7:2.5 B♭aug:1.5 Amaj7:4 F♯7:4 Bm7:4 E6:4 Amaj9:4 Aadd9:4"),
      (
        "Pre-chorus",
        "Bm7:4 Dm7:1.5 E7(♯5)/D:1 D7:1.5 D♭m7:2 C7:2 Bm11:1 E6:1 E♭9:2 Bm7:4 D♭/E:4 Amaj7:6 C7(♯5)/B♭:2"
      ),
      (
        "Chorus",
        "Amaj7:4 F♯7(♯5):4 Bm9:4 E7(♯5)/D:1.5 D9:2.5 F♯aug/D♭:4 F♯7(♭9):2 F♯7:2 Bm7:2 E9:2 B♭7(♭9):2 Amaj7:2"
      ),
    ]),
  Song(
    "人マニア", .haraguchi, .exact, .file, tempo: 150,
    url: "https://vocadb.net/S/520007",
    note:
      "Chords, bass and sung melody are the notes the artist released. The artist says no single instrument plays all the way through, so the chords and bass were collected from many sounds; most chords carry added notes, and each name is the closest simple one. The interlude has no bass and no singing.",
    sections: [
      (
        "Verse",
        "F♯9sus4:2 Fm7♭5/B:2 Am:2 C7(♯5)/D:2 F♯9sus4:2 G9/D:2 Adim7:2 Gaug/D:2 F♯9sus4:2 Fm7♭5/B:2 Am:2 C7(♯5)/D:2 F♯9sus4:2 G9/D:2 Adim7:1 A♭dim7:1 Em7♭5/G:1 F7:1"
      ),
      ("Pre-chorus", "Dmaj9:4 Fm:4 Em7:4 A7(♭9):4 Em:4 B♭m6:2 C7(♯9)/E♭:1 Bmaj7/E♭:1 B♭:4 B:4"),
      (
        "Chorus",
        "E9:2 E♭m7:2 Dm7♭5/A:2 D♭dim7:2 Bmaj7:2 B♭7(♯5):2 E♭m11:1.5 B9sus4/E:3.5 Bmaj9/E♭:1 Em7♭5/D:1 A♭7(♯5):1 B♭m7:1 A7(♯5)/D♭:1 Cm7♭5:1 Em6/G:1 A♭9:1.5 Bm7:1 B♭m7:1 Dm7♭5:1 F:1.5 E♭m:2"
      ),
      ("Interlude", "E♭maj7:2 A:2 D♭maj9:2 G:2 E♭m7:2 F:2 E:2 F6:2"),
    ]),
  Song(
    "スーパー類", .haraguchi, .exact, .file, tempo: 150,
    url: "https://vocadb.net/S/776112",
    note:
      "Chords, bass and sung melody are the notes the artist released; the released file is written at double speed and is halved here. Nearly every chord is struck off the beat. The pre-chorus has no separate bass in the released notes; its lowest chord note is the root.",
    sections: [
      (
        "Verse",
        "D♭maj7/F♯:2 D♭maj9/F:2 Emaj7:4 D♭maj7/F♯:2 D♭maj9/F:2 Emaj7:4 D♭maj7/F♯:2 D♭maj9/F:2 Emaj7:4 D♭maj7/F♯:2 D♭maj9/F:2 Emaj7:4"
      ),
      (
        "Pre-chorus",
        "F♯9sus4:2 A♭m7:2 Amaj9:2 F♯9/B♭:2 B9sus4:4 E7(♯5)/D:2 F♯7(♯5)/E:1 B♭7(♯5)/A♭:1 F♯9sus4:2 A♭m7:2 Amaj9:2 F♯9/B♭:2 B9sus4:4 E7(♯5)/D:4"
      ),
      (
        "Chorus",
        "D♭maj7/F♯:2 D♭maj9/F:2 Emaj7:4 D♭maj7/F♯:2 D♭maj9/F:2 Emaj7:4 D♭maj7/F♯:2 D♭maj9/F:2 Emaj7:4 D♭maj7/F♯:2 D♭maj9/F:2 Emaj7:4"
      ),
    ]),
  Song(
    "イガク", .haraguchi, .clear, .file, tempo: 170,
    url: "https://vocadb.net/S/588814",
    note:
      "Chords and sung melody are the notes the artist released; the bass line was measured from the official bass track. Most chords carry extra colour notes, so each name is the closest simple one: the A9 has no third, Gm and A♭m in the pre-chorus have a major seventh, and D♭ and E♭m at the end of the chorus have no third at all.",
    sections: [
      (
        "Verse",
        "A♭9sus4:3.5 Bm9:4.5 B♭m11:3.5 A9:4.5 A♭9sus4:3.5 B♭7(♯9♭13)/D♭:2.5 B♭7(♯5)/D:2 E♭m11:5.5 D7(♯5):2.5"
      ),
      (
        "Pre-chorus",
        "A♭m9:4 Gm:4 F♯9sus4:4 Em7/F:4 F♯7(♯5)/E:4 F7(♯5)/E♭:4 E7(♯5)/D:2 A♭m:2 B♭aug:4"
      ),
      (
        "Chorus",
        "A♭9sus4:3.5 Bm9:4.5 B♭m11:3.5 A9:4.5 A♭9sus4:3.5 B♭7(♯9♭13)/D♭:2.5 B♭7(♯5)/D:2 D♭:2 E♭m:1 D♭:2 E♭m:3"
      ),
    ]),
  Song(
    "重ねトマト缶", .haraguchi, .clear, .file, tempo: 140,
    url: "https://vocadb.net/S/777462",
    note:
      "Chords and sung melody are the notes the artist released. The bass is written only for the chorus: the released notes have no bass in the other two sections and the recording was not clear enough to read it, so chord roots there are less certain.",
    sections: [
      (
        "Chorus",
        "F♯m7:2 A♭m7:2 B♭m7:2 Amaj7:2 B9sus4:2 Cdim7:1 A♭/C:1 D♭9sus4:2 A7(♯5)/G:2 F♯m7:2 A♭m7:2 Amaj7:2 F♯7/B♭:2 Amaj9/B:2 B9sus4:2 E7(♯5)/D:4"
      ),
      (
        "Pre-chorus",
        "A♭m7:2 F♯7/B♭:2 A:2 Caug:2 A♭m7:2 F♯7/B♭:2 A:2 B:1 Caug:1 A♭m7:2 F♯7/B♭:2 A:2 Caug:2 A♭m7:2 F♯7/B♭:2 A:4"
      ),
      (
        "Bridge",
        "B:1 A♭m/B:1 Cmaj7:1 Am/C:1 E/B:2 F♯/B♭:1 B6:1 B/F♯:2 E/F:2 Amaj7:2 Am7♭5:2 Eadd9:2 B:2 A♭m:2 A♭/C:2 D♭m/A♭:1 A♭/C:1 Eadd9:1 Cdim7:1 Eadd9:1 Caug:3"
      ),
    ]),
  Song(
    "放送✴︎", .haraguchi, .clear, .file, tempo: 160,
    url: "https://vocadb.net/S/918240",
    note:
      "Chords and sung melody are the notes the artist released; the bass line was measured from the official bass track. At the start of the chorus the band plays only one short chord per bar over a bass riff on E. The Cm in the last chorus has a major seventh.",
    sections: [
      ("Pre-chorus", "Bm11:4 B♭m7♭5:4 Am7:2 Cmaj7:2 Bm7:1 D/G:1 B♭m7♭5:2 D9sus4:4 E♭aug:4"),
      (
        "Chorus",
        "Em9:13 Gm11:1 A♭m:1 Gaug/B:1 Aadd9/D♭:2 Cmaj7:2 Gadd9/B:1 E♭:1 E:1 Em7/B♭:1 A9sus4:1 Em7♭5:1 E7/A♭:1 Dm/F:1 Em:4"
      ),
      (
        "Last chorus",
        "G/C:2 Bm7:2 E♭dim7:2 Em7:1 Em7/D♭:1 Cmaj7:2 G7(♯5)/F:2 E9sus4:1 F7(♯5)/E♭:1 Dm7:2 D♭m7:2 Cm:2 Bm7:1.5 E♭dim7:0.5 E:1 C7(♯5)/B♭:1 Em/A:1 Em7:1 B♭7(♯5)/A♭:1 G7(♯5)/F:1"
      ),
    ]),
  Song(
    "タイムアウト代替ノイド", .haraguchi, .clear, .file, tempo: 134,
    url: "https://vocadb.net/S/782413",
    note:
      "Chords and sung melody are the notes the artist released; the bass line was measured from the official bass track. Many chords arrive a sixteenth note early, and the chord names round this to the nearest half beat. The chords carry many added notes, so each name is the closest simple one.",
    sections: [
      (
        "Main loop",
        "B♭m9:3.5 Bmaj7/G:2 B♭maj7/C:1.5 Amaj7:1 B♭m9:3.5 Fm11/A♭:1.5 Em9/G:1 F♯maj9:1 F7(♯9♭13):1"
      ),
      (
        "Pre-chorus",
        "D♭m9:2 Em9:2 Gm7:2 F♯7:2 Bmaj9:2 F♯6:2 Emaj7/B♭:2 E♭7(♯5):1.5 A♭m11:2.5 A9:1.5 A♭m11:2.5 C9:1.5 D♭9sus4:4.5"
      ),
      (
        "Chorus",
        "B♭m11:1 E♭7:1 Cm11:0.5 F9sus4:1 B♭m11:1.5 E♭7(♭9):0.5 A♭add9:1 Cm11:1 B♭m11:1.5 E♭7:1 Cm11:0.5 F♯m6/A:1 B♭9sus4:1.5 E♭7(♯5):1 A♭maj9:0.5 F♯7(♯5)/E:1 B♭9sus4/E♭:1.5 A♭add9:1 Cm11:0.5 Fm11:1 Dm11:1.5 G7(♭9):1 C6:0.5 A7(♭9)/D♭:1 B♭m11:1.5 E♭7:1 Cm11:0.5 F9sus4:1 B♭m11:1.5 E♭7(♭9):0.5 A♭maj9:0.5 E♭9sus4:0.5 F9sus4:0.5 D♭7(♯5)/B:1"
      ),
    ]),
  Song(
    "きゅびずむ", .haraguchi, .rough, .measured, tempo: 185,
    url: "https://vocadb.net/S/658971",
    note:
      "Everything here was measured from the short official preview after separating the voice, bass and other instruments, so treat it as a sketch. The bass moves almost every two beats, stepping down G, F♯, F.",
    sections: [
      (
        "Main loop",
        "E♭aug/B♭:2.5 Bm/B♭:2 Gm7:3.5 F♯7:2.5 C7:1.5 Fm7:2 E♭aug/D♭:2 Gm/C:2 F♯m6:2.5 Fm7:1 Gm7:1 A♭maj7:1 Am7♭5:0.5"
      )
    ]),
  Song(
    "前ノハナシ", .haraguchi, .rough, .measured, tempo: 180,
    url: "https://vocadb.net/S/741720",
    note:
      "The sung melody is exactly what the artist released. The chords, their rhythm and the chorus bass were measured from the official instrumental, so treat them as a sketch; the pre-chorus chords are the clearest part.",
    sections: [
      ("Pre-chorus", "Em:3.5 C/F:4 Em:4 E♭aug:2 B7:2 Em:4 C/F:4 C:2 D♭m7♭5:2 D7:4.5"),
      (
        "Chorus",
        "F♯aug:1 G:3 D/F♯:1.5 Em7:2.5 Fmaj7:4 Dm7:1 G7:3 Cadd9:2 G:1.5 B7(♯9)/E♭:2.5 Em7:2 Dm7:4 B♭7(♭13)/A♭:2 G7:2"
      ),
    ]),
  Song(
    "良い人", .haraguchi, .rough, .measured, tempo: 125,
    url: "https://vocadb.net/S/781780",
    note:
      "The sung melody is exactly what the artist released. The chords, their rhythm and the bass were measured from the official instrumental and are a sketch; in the verse only the bass notes that came back in the repeat are written.",
    sections: [
      ("Verse", "Fm11:4 G7(♭13):4 F♯maj9:4 F♯m9:4"),
      ("Chorus", "F♯maj9:4 C9sus4:4 B♭m9:4 Am7:4 F♯maj9:4 Fmaj7/C:2 C7:2 B♭9sus4:4"),
    ]),
  Song(
    "テイカー｛低下｝", .haraguchi, .rough, .measured, tempo: 170,
    url: "https://vocadb.net/S/1026899",
    note:
      "Everything here was measured from the short official preview after separating the voice, bass and other instruments, so treat it as a sketch. The loop is two bars long, and most chords arrive half a beat early.",
    sections: [
      (
        "Main loop",
        "B♭m11:2 E♭add9/G:1.5 A♭/D♭:1 A♭maj9:2 C/F:1 B♭m11:0.5 B♭m11:2 E♭add9/G:1.5 A♭/D♭:1 A♭maj9:2 C/F:1 B♭m11:0.5"
      )
    ]),
  Song(
    "祈りニ愛ヲ", .haraguchi, .rough, .measured, tempo: 183,
    url: "https://vocadb.net/S/875741",
    note:
      "Everything here was measured from the short official preview after separating the voice, bass and other instruments, so treat it as a sketch. Both passages begin with nearly the same melody over different chords.",
    sections: [
      (
        "First passage",
        "Fadd9/A:4 C7/B♭:3.5 D♭dim7:4.5 Dm9:1.5 D♭9:1.5 C9sus4:2.5 F7/B:2.5 Gm9:1.5 Dm/A:1.5 B♭maj7:3 C:2 F7/E♭:3.5 Dm7:0.5"
      ),
      (
        "Second passage",
        "Dm7:4 Cm7:3.5 F9:2.5 Faug/B:2 Gm9:1.5 Am7:2.5 B♭6:2 B7(♭13):2 C9sus4:4 C:4"
      ),
    ]),
  Song(
    "幽艶", .haraguchi, .rough, .measured, tempo: 180,
    url: "https://vocadb.net/S/937526",
    note:
      "Measured from the 30-second store preview, where nothing repeats, so these are chord names only: no rhythm, bass or melody could be confirmed. The clearest idea is the bass stepping down B, B♭, A, A♭.",
    sections: [
      ("First passage", "Emaj9:2 E♭m11:2 E♭9sus4:2 B♭9/D:2"),
      ("Falling line", "B6:2 B♭m7:3 Amaj9:3 A♭m7:4"),
    ]),
  Song(
    "本来のサル", .haraguchi, .rough, .measured, tempo: 185,
    url: "https://vocadb.net/S/614618",
    note:
      "Everything here was measured from the short official preview after separating the voice, bass and other instruments, so treat it as a sketch. The falling line C, B, B♭ comes twice under two different melodies; the bass could only be read the second time.",
    sections: [
      ("Main loop", "Cm9:4 Bmaj7:4 B♭9sus4:4 B♭:4"),
      ("Main loop, second time", "Cm9:4 Bmaj7:4 B♭9sus4:4 B♭:4"),
    ]),
]
