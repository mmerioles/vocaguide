/// Made from the study notes described in docs/RESEARCH.md. Best evidence first, then popularity.
let readJamieSongs: [Song] = [
  Song(
    "BUTCHER VANITY", .jamie, .clear, .measured, tempo: 142,
    url: "https://vocadb.net/S/605339",
    note:
      "Measured from the separate instrument and voice tracks the artists released. Later choruses move up a semitone, and the fast middle section has no melody here because it could not be read well.",
    sections: [
      ("Verse", "Gmaj7:2 F♯:2 Bm7:4 Gmaj7:2 F♯:2 Bm7:4"),
      ("Chorus", "Bm7:4 Gmaj7:2 F♯:2 Bm7:4 Gmaj7:2 F♯:2 Bm7:4 Gmaj7:2 F♯:2 Bm7:4 Gmaj7:2 F♯:2"),
      (
        "Middle section",
        "F♯maj7:1 D:1 B♭:1 D♭:1 Dmaj7:1 D♭:1 B:1 A:1 B♭:1 F♯7:1 B♭:1 D♭:1 Dmaj7:1 E6:1 A♭:1 G:1"
      ),
    ]),
  Song(
    "Spoken For", .jamie, .clear, .measured, tempo: 138,
    url: "https://vocadb.net/S/820162",
    note:
      "Measured from the separate instrument and voice tracks the artists released. The band pushes most chord changes half a beat early.",
    sections: [
      (
        "Verse",
        "F♯:4 Emaj7:2.5 Fmaj7:1 F♯:3.5 Gm7:1 A♭m7:2.5 Gm7:1 F♯:4.5 Emaj7:2.5 Fmaj7:1 F♯:3.5 Gm7:1 A♭m7:2.5 Gm7:1 F♯:0.5"
      ),
      ("Pre-chorus", "Emaj7:3.5 E♭m7:8.5 Emaj7:7.5 E♭:8.5"),
      ("Chorus", "D♭m9:7 G7:0.5 F♯6:8 Bmaj9:2.5 Gdim7:1.5 A♭m7:2.5 Cmaj9:2 D♭m9:7 G7:0.5 F♯6:0.5"),
      (
        "Chorus, second half",
        "F♯6:7.5 Bmaj9:2.5 Gdim7:1.5 A♭m7:2.5 Cmaj9:1.5 D♭m9:2.5 Fm7♭5:1.5 F♯6:4 Bmaj9:2.5 Gdim7:1.5 A♭m7:2.5 Cmaj9:2"
      ),
      (
        "Bridge",
        "D♭m9:3 G7:0.5 F♯9sus4:3.5 C:0.5 D♭m9:3.5 G7:0.5 F♯aug:3.5 G:0.5 A♭9sus4:4 Amaj9:4 A♭9sus4:4 Amaj9:3.5 C:0.5 D♭m9:0.5"
      ),
    ]),
  Song(
    "Machine Love", .jamie, .clear, .measured, tempo: 175,
    url: "https://vocadb.net/S/600890",
    note:
      "The sung notes come from the artist's own vocal file; the chords and bass were read from her separate recordings. In the first part of the bridge the keys play only single low notes, so those chords are partly judged from the voice.",
    sections: [
      (
        "Verse",
        "A♭maj7:4 E♭maj9:4 A♭maj7:4 E♭maj9:1.5 Em7♭5:2.5 Fm9:4 C9sus4:4 Fm9:4 C9sus4:1.5 Am7♭5:2.5"
      ),
      ("Pre-chorus", "Fm9:3 Am7♭5:1 Cm7/B♭:4 Fm9:4 Cm7/B♭:2 E♭7/B:2 Cm9:8 D♭maj9:8"),
      ("Chorus", "Fm9:4 B♭9sus4:4 E♭maj9:4 C9sus4:4 Fm9:4 B♭9sus4:2 B6:2 Cm7:4 B♭m9:2 E♭9sus4:2"),
      (
        "Second half of chorus",
        "A♭maj7:4 E♭maj9:4 A♭maj7:4 E♭maj9:4 A♭maj7:2 B6:2 Cm7:1.5 F9:2.5 Fm9:2 B♭9sus4:2 E♭maj9:2 Am7♭5:2"
      ),
      ("Interlude", "B♭9sus4:4 E♭maj9:4 B♭9sus4:4 E♭maj9:2 Em9:2"),
      ("Bridge", "Gm:8 A♭:8 B♭:4 B:4 Cm7:4 B♭m9:2 E♭9sus4:2"),
      ("Bridge ending", "Fm9:4 Gm7:4 A♭maj7:4 Am7♭5:4 B♭9sus4:8 B♭7:4"),
    ]),
  Song(
    "weathergirl", .jamie, .clear, .measured, tempo: 169,
    url: "https://vocadb.net/S/663744",
    note:
      "Measured from the separate instrument and voice tracks the artists released, with the tempo from their tempo map. All sections come from the first two minutes, where the tempo is steady.",
    sections: [
      ("Verse", "E♭maj7:4 B♭maj9:4 E♭maj7:4 B♭maj9:1 Bm7♭5:3 Cm9:4 G9sus4:4 Cm9:4 G9sus4:1 Dm7:3"),
      ("Pre-chorus", "Cm9:8 Gm11:8 Cm9:8 Gm11:8"),
      (
        "Chorus",
        "Gm9:4 Dm7:4 E♭maj9:4 B♭maj9:2 G7(♯9)/B:2 Cm9:3 A♭maj9:1 Gm11:3 Em7♭5:1 E♭maj7:4 F6:1.5 D7:2.5"
      ),
      ("Chorus, second half", "Gm9:4 Dm7:4 E♭maj9:4 B♭maj9:2 G7(♯9)/B:2 D♭maj7:4 D7:4"),
    ]),
  Song(
    "Human", .jamie, .clear, .measured, tempo: 200,
    url: "https://vocadb.net/S/886353",
    note:
      "Measured from the separate instrument and voice tracks the artists released. The last choruses are the same music a semitone higher.",
    sections: [
      ("Quiet verse", "Gmaj7:4 Bm7:8 Gmaj7:8 Bm7:4 F♯m7:4 Gmaj7:4"),
      ("Verse", "F♯m7:2 F♯m7/E:2 Gmaj7:4 F♯m7:4 Dmaj9:4 F♯m7:1.5 Fm7:2.5 Em9:4 A:4 Bm7:2 B♭7:2"),
      ("Chorus", "A6:4 Bm7:3.5 F♯m7:4.5 Gmaj7:3.5 A:4.5 Bm7:3.5 Cmaj9:4.5 Gmaj7:3.5 A6:0.5"),
      ("Chorus, ending", "A6:4 Bm7:3.5 F♯m7:2.5 Fm7:2 Em7:3.5 A7:0.5"),
    ]),
  Song(
    "炜WARD ROMANCE", .jamie, .clear, .measured, tempo: 169,
    url: "https://vocadb.net/S/687774",
    note:
      "Measured from the separate instrument and voice tracks the artists released. The part before the chorus has only voice and a single line, so it has no chords to show.",
    sections: [
      ("Opening", "E♭m:4 D♭:4 B:4 B♭m:3.5 D♭:0.5 E♭m:4 D♭:4 B:4 B♭m:3.5 D♭:0.5"),
      ("Verse", "E♭m:4 D♭:4 B:4 B♭m:3.5 D♭:0.5 E♭m:4 D♭:4 B:4 B♭m:3.5 D♭:0.5"),
      ("Chorus", "E♭m7:2 D♭:1.5 F♯maj7:4 A♭m7:4 D♭6:4.5 E♭m7:2 D♭:1.5 F♯maj7:4 A♭m7:4 D♭6:4.5"),
      (
        "Chorus, second half",
        "E♭m7:2 D♭:1.5 F♯maj7:4 A♭m7:4 D♭6:4.5 E♭m7:2 D♭:1.5 F♯maj7:4 A♭m7:4 D♭6:4.5"
      ),
    ]),
  Song(
    "Water the Roses", .jamie, .clear, .measured, tempo: 130,
    url: "https://vocadb.net/S/725359",
    note:
      "Measured from the separate instrument and voice tracks the artists released. The beat is split into three equal parts, so the notes swing.",
    sections: [
      ("Verse", "D♭m:2 A:2 B:2 E:2 D♭m:2 A:2 B:2 E:2 D♭m:2 A:2 B:2 E:2 D♭m:2 A:2 B:2 E:2"),
      ("Chorus", "D♭m:2 A:2 B:2 E:2 D♭m:2 A:2 B:2 E:2 D♭m:2 A:2 B:2 E:2 D♭m:2 A:2 B:2 E:2"),
      ("Second section", "B6:4 D♭m7:4 Amaj7:8 B6:4 D♭m7:4 Amaj7:8"),
    ]),
  Song(
    "streetcat", .jamie, .clear, .measured, tempo: 165,
    url: "https://vocadb.net/S/1004092",
    note:
      "Measured from the separate instrument and voice tracks the artists released. The piano keeps pushing ahead of the beat while the bass waits for the bar line.",
    sections: [
      ("Chorus", "Dm9:7.5 Em7:8 Dm9:8 Am9:8 Dm9:0.5"),
      ("Chorus, second half", "Dm9:7.5 Em7:8 Fmaj7:8 Am9:4 Gm9:2 C9sus4:2 Dm9:0.5"),
    ]),
  Song(
    "ROT FOR CLOUT", .jamie, .clear, .measured, tempo: 172,
    url: "https://vocadb.net/S/608740",
    note:
      "The sung notes come from the artist's own vocal file; the chords and bass were read from her separate recordings. In some choruses the voice climbs in quarter tones, which lie halfway between two piano keys, so any such note is written as the nearest key.",
    sections: [
      ("Verse", "B♭maj7:3.5 E♭9:4.5 Am7:3.5 D7:4.5 Gm9:3.5 E♭9:4.5 Dm9:8"),
      ("Pre-chorus", "E♭9:4 Dm9:4 E♭9:4 Dm9:4 Gm9:4 E♭9:4"),
      ("Chorus", "B♭maj7:3.5 E♭9:4.5 Am7:3.5 D7:4.5 Gm9:3.5 E♭9:4.5 Dm9:8"),
      (
        "Chorus ending",
        "Gm9:3.5 E♭9:4.5 Dm9:8 B♭maj7:2.5 B♭maj7/C:0.5 A9/D♭:0.5 Dm9:0.5 E♭9:2 A7(♯9♭13):2"
      ),
      (
        "Second verse, quick changes",
        "B♭maj7:3.5 E♭9:4.5 Am7:3.5 D7:4.5 Gm9:2 C7:1.5 Fm9:2 B♭7:2.5 E♭9:4 A7:4"
      ),
      ("Bridge", "Gm9:4 C7:4 A7/D♭:4 Dm7:4 E♭maj7:4 B♭maj7:4 A7(♭9)/D♭:4 Dm7:4"),
      ("Bridge ending", "Gm9:4 C7:4 A7/D♭:4 Dm7:4 Gm9:4 E♭9:4"),
    ]),
  Song(
    "Queen of Venus", .jamie, .clear, .measured, tempo: 174,
    url: "https://vocadb.net/S/744336",
    note:
      "Measured from the separate instrument and voice tracks the artists released. The synth repeats each chord in steady eighth notes. The verse has no chord instrument, only voice, bass and drums, so it is not shown.",
    sections: [
      ("Pre-chorus", "E♭m7:4.5 A♭:3.5 E♭m7:4.5 A♭:3.5 B♭m7:4.5 Bmaj7:3.5 B♭m7:4.5 Bmaj7:3.5"),
      (
        "Pre-chorus, second half",
        "E♭m7:4.5 A♭:3.5 E♭m7:4.5 A♭:3.5 B♭m7:4.5 Bmaj7:3.5 B♭m7:4.5 Bmaj7:3.5"
      ),
      (
        "Chorus",
        "F♯maj7:4 B♭m7:2 Fm7:2 F♯maj7:4 D♭maj7:1.5 Fm7:2.5 F♯maj7:4 B♭m7:2 Fm7:2 F♯maj7:4 A♭add9:2 D♭maj7:2"
      ),
      (
        "Chorus, second half",
        "F♯maj7:4 B♭m7:2 Fm7:2 F♯maj7:4 D♭maj7:1.5 Fm7:2.5 F♯maj7:4 B♭m7:2 Fm7:2 F♯maj7:4 A♭add9:2 D♭maj7:2"
      ),
    ]),
  Song(
    "I Wish That I Could Fall", .jamie, .clear, .measured, tempo: 140,
    url: "https://vocadb.net/S/682445",
    note:
      "The sung melody comes from the artist's own vocal project file, note for note. The chords, their strumming rhythm and the bass line are read from the separate guitar and bass tracks she released.",
    sections: [
      ("Verse", "Amaj9:3.5 D♭m9:4.5 Amaj9:3.5 D♭m9:4.5 F♯m9:3.5 B9sus4:4.5"),
      (
        "Verse, longer version",
        "Amaj9:3.5 D♭m9:4.5 Amaj9:3.5 D♭m9:4.5 F♯m9:3.5 D♭m9:4.5 F♯m9:3.5 B9sus4:4.5"
      ),
      (
        "Chorus, first half",
        "F♯m9:3.5 B6:4.5 D♭m7:3.5 Bm9:2.5 E9sus4:2 Amaj9:3.5 B6:4 Emaj9:4 D♭m7:4.5"
      ),
      (
        "Chorus, second half",
        "Amaj9:3.5 B6:4.5 D♭m9:2 Cm9:1.5 Bm9:2.5 E9sus4:2 F♯m9:3.5 B6:4 Emaj9:4 D♭m7:4.5"
      ),
      ("Outro", "Emaj9:4 F♯m9:2 B6:1.5 Emaj9:4.5 F♯m9:2 B6:2"),
    ]),
  Song(
    "Cadmium Colors", .jamie, .clear, .measured, tempo: 148,
    url: "https://vocadb.net/S/653373",
    note:
      "The sung notes come from the artist's own vocal file; the chords and bass were read from her separate recordings. The song runs at 148 BPM and the bridge at 182 BPM.",
    sections: [
      ("Verse", "G7:3.5 Em7:4 Fmaj7:3 Em7:1 Fmaj7:4 G7:4 Em7:4 Fmaj7:3 Em7:1 Fmaj7:4 Dm9:0.5"),
      (
        "Pre-chorus",
        "Dm9:3.5 G6:4 Cmaj9:4 Am9:4 Dm9:4 G6:3 Em7:1 Fmaj7:3 Em7:1 Fmaj7:3 Em7:1 Fmaj7:0.5"
      ),
      (
        "Chorus",
        "Fmaj9:2 Cmaj9:2 Am9:2 G6:1.5 Fmaj9:2.5 Cmaj9:2 Am9:2 Em7:1.5 Fmaj9:2.5 Cmaj9:2 Am9:2 G6:1.5 Fmaj9:3 Em7:1 Fmaj9:4.5"
      ),
      ("Bridge (182 BPM)", "Dm9:7.5 G6:8 Cmaj9:4 Am9:4 Fmaj9:3 Em7:1 Fmaj9:4.5"),
      ("Saxophone solo (182 BPM)", "Fmaj9:7.5 G6:8 Fmaj9:0.5"),
    ]),
  Song(
    "Dance Delightful", .jamie, .clear, .measured, tempo: 170,
    url: "https://vocadb.net/S/733157",
    note:
      "The verse chords are plucked one or two notes at a time, and the chorus plays them as full chords. All parts are measured from the released separate tracks; nobody sings in the second half of the chorus.",
    sections: [
      ("Verse", "Bmaj9:6 D♭6:2 A♭9sus4:4 D♭6:2 E♭m7:2 Bmaj9:6 D♭6:2 A♭9sus4:4 D♭6:4"),
      ("Verse, second half", "Bmaj9:6 D♭6:2 A♭9sus4:4 D♭6:2 E♭m7:2 Bmaj9:6 D♭6:2 A♭m11:4 D♭6:4"),
      (
        "Pre-chorus",
        "Bmaj9:2 B♭m7:1.5 A♭m9:4.5 Bmaj9:2 B♭m7:1.5 A♭m9:2.5 D♭6:2 Bmaj9:2 B♭m7:1.5 A♭m9:4.5 D♭m9:3.5 F♯9:4.5"
      ),
      (
        "Chorus",
        "Bmaj9:2 B♭m7:1.5 A♭m9:4.5 Bmaj9:2 B♭m7:1.5 A♭m9:2.5 D♭6:2 Bmaj9:2 B♭m7:1.5 A♭m9:4.5 Bmaj9:2 D♭6:1.5 E♭m7:2.5 F♯9:2"
      ),
      (
        "Chorus, second half (no singing)",
        "Bmaj9:2 B♭m7:1.5 A♭m9:4.5 Bmaj9:1.5 B♭m7:2 A♭m9:2.5 E♭m7:2 Bmaj9:2 B♭m7:1.5 A♭m9:4.5 D♭m11:3.5 F♯9:4.5"
      ),
    ]),
  Song(
    "FIRE!!!", .jamie, .clear, .measured, tempo: 165,
    url: "https://vocadb.net/S/600891",
    note:
      "The verse is four plain piano chords, and the busier chords wait until the chorus. All parts are measured from the released separate tracks; the bridge is heard only once, so its two aug chords are the least certain.",
    sections: [
      (
        "Verse, first half",
        "F♯m:1.5 E:2 D:2.5 D♭:2 F♯m:1.5 E:2 D:2.5 D♭:2 F♯m:1.5 E:2 D:2.5 D♭:2 F♯m:1.5 E:2 D:2 D♭:2.5"
      ),
      (
        "Verse, second half",
        "F♯m:1.5 E:2 D:2.5 D♭:2 F♯m:1.5 E:2 D:2.5 D♭:2 F♯m:1.5 E:2 D:2.5 D♭:2 F♯m:1.5 E:2 D:2.5 D♭:2"
      ),
      ("Chorus", "Bm7:3.5 E:4.5 Amaj7:3.5 Dmaj7:4.5 A♭m7♭5:3.5 D♭:4.5 F♯m7:3.5 Em7:2.5 A9sus4:2"),
      (
        "Chorus, second half",
        "Bm7:3.5 E:4.5 Amaj7:3.5 Dmaj7:4.5 A♭m7♭5:3.5 D♭:4.5 F♯m7:3.5 F♯7:4.5"
      ),
      ("After the chorus", "Bm9:7.5 F♯m9:8 Bm9:8 D♭:8.5"),
      (
        "Bridge",
        "Dmaj9:1.5 D♭aug:2.5 F♯m9:1.5 Emaj7:2.5 Dmaj9:2 Faug:2 F♯m9:2 D♭m7:2 Dmaj9:2 D♭aug:2 F♯m9:1.5 Emaj7:2.5 D9:4 D♭:4"
      ),
    ]),
  Song(
    "Clouddrop", .jamie, .clear, .measured, tempo: 180,
    url: "https://vocadb.net/S/806040",
    note:
      "The melody, chords and bass were all read from the separate recordings the artist released, so a few notes or timings may be slightly off. The song starts at 180 BPM; the slower middle part, which stays mostly on one chord, is left out.",
    sections: [
      ("Main loop", "Gmaj9:7.5 Am9:8 Em9:8 Dadd9:8 Gmaj9:0.5"),
      ("Second loop", "E♭maj9:7.5 F9:8 Cm9:16 E♭maj9:0.5"),
      ("Second loop ending", "E♭maj9:7.5 F9:8 E♭maj9:8.5 Dadd9:8"),
      ("Main loop, second singing", "Gmaj9:7.5 Am9:8 Em9:8 Dadd9:8 Gmaj9:0.5"),
      ("Third loop", "Cm9:4 F6:3.5 B♭maj9:4.5 Gm9:3.5 Cm9:4.5 F6:3.5 B♭maj9:4.5 Gm9:3.5 Cm9:0.5"),
      ("Third loop ending", "Cm9:4 F6:3.5 B♭maj9:4.5 Gm9:3.5 E♭maj9:8 Dadd9:8.5"),
      ("Main loop, full band", "Gmaj9:7.5 Am9:8 Em9:8 Dadd9:8 Gmaj9:0.5"),
    ]),
  Song(
    "Dyad", .jamie, .clear, .measured, tempo: 190,
    url: "https://vocadb.net/S/682443",
    note:
      "The melody, chords and bass were all read from the separate recordings the artist released, so a few notes or timings may be slightly off. The verse, pre-chorus and bridge are sung loosely, so their melody is less certain than the chorus.",
    sections: [
      ("Verse", "Gmaj9:12 Gmaj7/A:2.5 Dmaj7:15.5 Gmaj9:2"),
      (
        "Pre-chorus",
        "Em7:2 A9:4.5 Dmaj9:3.5 Bm9:4.5 Em7:3.5 A9:4.5 F♯m7:1.5 B♭dim7:2 Bm9:2 A♭m7♭5:2 Em7:2"
      ),
      (
        "Chorus",
        "Dmaj9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2 Bm9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2 Dmaj9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2 Bm9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2"
      ),
      (
        "Second half of chorus",
        "Dmaj9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2 Bm9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2 Dmaj9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2 Bm9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2"
      ),
      (
        "Chorus ending",
        "Dmaj9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2 Bm9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2 Dmaj9:2.5 Gmaj9:1.5 A9sus4:2 F♯m7:2 Bm9:2.5 Gmaj9:1.5 A9sus4:2 Bm7:1 B♭maj7:1"
      ),
      (
        "Bridge",
        "Bm9:2 F♯m/B♭:4.5 A6:3.5 A♭m7♭5:4.5 Gmaj7:3.5 Dmaj9:4.5 F♯m7:1.5 B♭dim7:2 Bm9:2 A♭m7♭5:2 Em7:2"
      ),
    ]),
  Song(
    "SQUARE UP", .jamie, .clear, .measured, tempo: 170,
    url: "https://vocadb.net/S/883008",
    note:
      "The hook chords and the whole tune come note for note from the artist's own project files. The bass and the other sections are measured from the separate instrument tracks.",
    sections: [
      ("Verse", "Bm9:6.5 E:1 Bm9:7 E:1 Dmaj9:8.5 Dmaj9:5.5 Eadd9:2.5"),
      (
        "Hook, first half",
        "Dmaj9:6 F♯m7/E:1.5 Dmaj9:4.5 F♯m7:2.5 Em7:1 Dmaj9:6.5 F♯m7/E:1.5 Dmaj9:4.5 D♭m7:2.5 F♯m7:1.5"
      ),
      (
        "Hook, second half",
        "Bm11:6 F♯m7/E:1.5 Bm11:4.5 F♯m7:2.5 Em7:1 Dmaj9:6.5 F♯m7/E:1.5 D♭m7:4.5 F♯m7:2.5 E:1.5"
      ),
      (
        "After the hook",
        "Dmaj7:2 D♭7:1.5 F♯m9:4.5 Dmaj7:2 D♭7:1.5 F♯m9:4.5 Dmaj7:2 D♭7:1.5 F♯m9:4.5 Dmaj7:3.5 D♭7:4.5"
      ),
      (
        "Breakdown (no singing)",
        "Dmaj9:4 F♯m7:3.5 Amaj7:6.5 D♭m7:1.5 Dmaj9:4.5 F♯m7:3.5 Amaj7:6 E:2.5"
      ),
    ]),
  Song(
    "little anger", .jamie, .clear, .measured, tempo: 118,
    url: "https://vocadb.net/S/831122",
    note:
      "The sung melody comes from the artist's own vocal project file. The plucked chords and the bass were read from the official separate tracks; the plucks bounce between two halves of each chord on every eighth note.",
    sections: [
      ("Verse", "A♭maj7:8 Gm7:4 Cm:4 Fm9:2 Cm7/B♭:2 Fm9:2 Cm7/B♭:2 Fm9:2 Cm7/B♭:2 E♭maj9:4"),
      (
        "Chorus",
        "Fm9:4 A♭m/B:4 C9sus4:2 E♭maj9:2 D♭add9:4 Fm9:2 Cm7/B♭:2 Fm9:2 Cm7/B♭:2 Fm9:2 Cm7/B♭:2 E♭maj9:4"
      ),
      ("Bridge ending", "Fm9:2 Cm7/B♭:2 Fm9:2 Cm7/B♭:2 Fm9:2 B♭aug:6"),
    ]),
  Song(
    "🤼‍♀️ (:women_wrestling:)", .jamie, .clear, .measured, tempo: 175,
    url: "https://vocadb.net/S/451021",
    note:
      "The Bm9, D♭m7, Dmaj9 turn that opens the song returns in almost every section, with short pushed chords. The melody is measured from the released vocal track and the backing parts from the separate instrument tracks.",
    sections: [
      (
        "Verse",
        "Bm9:2.5 D♭m7:1 Dmaj9:4.5 Bm9:2.5 D♭m7:1 Dmaj9:2.5 E9sus4:2 Bm9:2.5 D♭m7:1 Dmaj9:4.5 E9sus4:2.5 Fdim7:1 F♯m7:2.5 Cdim7:2"
      ),
      (
        "Verse, second half",
        "Bm9:2.5 D♭m7:1 Dmaj9:4.5 Bm9:2.5 D♭m7:1 Dmaj9:2.5 E9sus4:2 Bm9:2.5 D♭m7:1 Dmaj9:4.5 E9sus4:2.5 D♭7:1 F♯m7:2.5 E♭m7♭5:2"
      ),
      (
        "Chorus",
        "Bm9:2.5 D♭m7:1 Dmaj9:4.5 Bm9:2.5 D♭m7:1 Dmaj9:2.5 E9sus4:2 Bm9:2.5 D♭m7:1 Dmaj9:4.5 E9sus4:3.5 F♯m7:2.5 Em7:2"
      ),
      (
        "Chorus, second half",
        "Bm9:2.5 D♭m7:1 Dmaj9:4.5 Bm9:2.5 D♭m7:1 Dmaj9:2.5 E9sus4:2 Bm9:2.5 D♭m7:1 Dmaj9:4.5 E9sus4:2.5 D♭7:1 F♯m7:2.5 E♭m7♭5:2"
      ),
      ("After the chorus", "E9sus4:4 Amaj9:4 E9sus4:4 Amaj9:4"),
      (
        "Bridge",
        "Dmaj9:2.5 D♭m7:1 Bm11:4.5 Dmaj9:2.5 D♭m7:1 Bm7:2.5 E9sus4:2 Dmaj9:2.5 D♭m7:1 Bm11:4.5 E9sus4:2.5 D♭7:1 F♯m7:2.5 E♭m7♭5:2"
      ),
    ]),
  Song(
    "ringtone", .jamie, .clear, .measured, tempo: 180,
    url: "https://vocadb.net/S/912104",
    note:
      "The sung melody comes from the artist's own vocal project file. The chords were read from the ringtone sound that plays them and the bass from its own track, both official separate tracks.",
    sections: [
      (
        "Verse",
        "Cm9:1.5 A♭maj7:2.5 Cm9:1.5 A♭maj7:2.5 Cm9:1.5 A♭maj7:2.5 Cm9:1.5 A♭maj7:2.5 Cm9:1.5 A♭maj7:2.5 Cm9:1.5 A♭maj7:2.5 Cm9:1.5 A♭maj7:2.5 Cm9:1.5 A♭maj7:2.5"
      ),
      ("Chorus", "A♭maj7:8 Cm9:8 A♭maj7:8 Cm9:4 B♭:4"),
    ]),
  Song(
    "Breeze Blows", .jamie, .clear, .measured, tempo: 178,
    url: "https://vocadb.net/S/682446",
    note:
      "The melody, chords and bass were all read from the separate recordings the artist released, so a few notes or timings may be slightly off. The tempo is 178 BPM, with a slower passage before the last chorus.",
    sections: [
      ("Verse", "Fmaj7:3.5 G7:4.5 Am7:3.5 Cmaj7:2.5 B:2 B♭maj7:3.5 Fmaj7:4 Dm7:4.5 Em7:4"),
      ("Chorus", "Fmaj9:8 G7/E:8 Am:8 Gm9:4 C7:2 F♯m7♭5:2"),
      ("Second half of chorus", "Fmaj9:8 G7/E:8 Am:8 Gm9:4 C7:2 F♯m7♭5:2"),
      (
        "Verse tune over the chorus chords",
        "Fmaj9:6 G9sus4:2 G7/E:8 Am:7 Am/A♭:1 Gm9:4 C7/G:2 F♯m7♭5:2"
      ),
      ("Last chorus", "Fmaj9:8 G7/E:6 A♭dim7:2 Am:4 A♭maj7:4 Gm9:4 C7:2 F♯m7♭5:2"),
    ]),
  Song(
    "When Spring Comes", .jamie, .clear, .measured, tempo: 158,
    url: "https://vocadb.net/S/432264",
    note:
      "The last chorus is the same music moved up two semitones. All parts are measured from the released separate tracks, and the verse melody is the least certain part because several voices sing at once.",
    sections: [
      (
        "Verse",
        "Cmaj7:1.5 Bm:2.5 Em9:1.5 Bm7:2.5 A9sus4:1.5 D6:2.5 Em9:1.5 Gmaj7:2.5 Cmaj7:1.5 Bm:2.5 Em9:1.5 Bm7:2.5 A9sus4:1.5 D6:2 Em7:1.5 E♭m7:1 Dm7:1 D♭m7♭5:1"
      ),
      ("Pre-chorus", "Cmaj7:4 D6:2 Bm7:2 Em7:4 Am7/G:4 Am7:4 Bm7:4 Cmaj9:4 D9sus4:4"),
      (
        "Chorus",
        "Cmaj7:1.5 Bm:2.5 Em9:1.5 Bm7:2.5 A9sus4:1.5 D6:2.5 Em9:1.5 Gmaj7:2.5 Cmaj7:1.5 Bm:2.5 Em9:1.5 Bm7:2.5 A9sus4:1.5 D6:2 Em7:1.5 E♭m7:1 Dm7:1 D♭m7♭5:1"
      ),
      (
        "Chorus, second half",
        "Cmaj7:1.5 Bm:2.5 Em9:1.5 Bm7:2.5 A9sus4:1.5 D6:2.5 Em9:2 Gmaj7:2 Cmaj7:1.5 Bm:2.5 Em9:1.5 Bm7:2.5 A9sus4:1.5 D6:2 Em7:1.5 E♭m7:1 Dm7:1 D♭m7♭5:1"
      ),
      ("After the chorus", "Cmaj7:4 Am9:4 Bm7:4 Em9:2 Gmaj7:2 Am9:4 D6:4 Gmaj9:4 Dm:2 D♭m7♭5:2"),
      (
        "Last chorus, new key",
        "Dmaj9:1.5 D♭m7:2.5 F♯m7:1.5 D♭m7:2.5 B9sus4:1.5 E6:2.5 F♯m7:1.5 Amaj7:2.5 Dmaj9:1.5 D♭m7:2.5 F♯m7:1.5 D♭m7:2.5 B9sus4:1.5 E6:2 F♯m7:1.5 Fm7:1 Em7:1 E♭m7♭5:1"
      ),
    ]),
  Song(
    "My Darling, My Companion", .jamie, .clear, .measured, tempo: 122,
    url: "https://vocadb.net/S/682450",
    note:
      "The melody, chords and bass were all read from the separate recordings the artist released, so a few notes or timings may be slightly off. In the verse two voices trade lines, written here as one melody, and the breakdown without bass is left out.",
    sections: [
      ("Verse", "B♭maj9:7.5 Fmaj9:4.5 Dm7:2 Cm7:2 B♭maj9:4 Am7:4 G9sus4:1.5 C6:2 Fmaj9:4.5"),
      ("Verse, second half", "B♭maj9:7.5 Fmaj9:4.5 Dm7:2 Cm7:2 B♭maj9:8 Dm7:4 E♭6:4"),
      ("Pre-chorus", "B♭maj9:8 G9sus4:1.5 C6:2 G9sus4:2 C6:2 G9sus4:2 C6:2 G9sus4:4.5"),
      (
        "Chorus",
        "B♭maj9:3.5 Am7:4 G9sus4:2 C6:2 Fmaj9:3 Gm11:1 Am7:0.5 B♭maj9:3.5 Am7:4 G9sus4:2 C6:2 Dm7:2 Cm7:2.5"
      ),
      (
        "Chorus, second half",
        "B♭maj9:3.5 Am7:4 G9sus4:2 C6:2 Fmaj9:3 Gm11:1 Am7:0.5 B♭maj9:3.5 Am7:4 G9sus4:2 C6:2.5 G9sus4:1.5 C6:2.5"
      ),
    ]),
  Song(
    "Object of Affection", .jamie, .clear, .measured, tempo: 113,
    url: "https://vocadb.net/S/682449",
    note:
      "The melody, chords and bass were all read from the separate recordings the artist released, so a few notes or timings may be slightly off. The middle part without bass is left out.",
    sections: [
      (
        "Verse",
        "Cm7:3.5 F9:4.5 A♭maj7:2 Gm7:2 A♭maj7:2 E♭maj9:2 Cm7:3.5 F9:4.5 A♭maj7:2 Gm7:2 A♭maj7:2 E♭maj9:2"
      ),
      ("Second loop", "Cm9:3 F9:5 A♭maj9:6 Bmaj7:2 Cm7:4 F9:4"),
      (
        "Chorus",
        "Cm7:1.5 F9:2.5 A♭maj9:1.5 E♭maj9:2.5 Cm7:1.5 F9:2.5 A♭maj9:1.5 E♭maj9:2.5 Cm7:1.5 F9:2.5 A♭maj9:1.5 E♭maj9:2.5 Cm7:1.5 F9:2.5 A♭maj9:2 B♭9sus4:1 Bmaj7:1"
      ),
      (
        "Chorus, second half",
        "Cm7:1.5 F9:2.5 A♭maj9:1.5 E♭maj9:2.5 Cm7:1.5 F9:2.5 A♭maj9:1.5 E♭maj9:2.5 Cm7:1.5 F9:2.5 A♭maj9:1.5 E♭maj9:2.5 Cm7:1.5 F9:2.5 A♭maj9:2 B♭9sus4:1 Bmaj7:1"
      ),
      ("Bridge", "Dmaj9:4 E9sus4:4 Bm9:2 Fmaj7:2 Em9:2 A9:2 Am9:2 D9sus4:2 Gm9:2 C9sus4:2 F7:8"),
      ("Descending bass section", "Cm9:4 Bmaj9:4 B♭7:4 Am7:4 A♭maj9:4 Emaj9:4 F9:8"),
    ]),
  Song(
    "Aggrandicize", .jamie, .clear, .measured, tempo: 126,
    url: "https://vocadb.net/S/682447",
    note:
      "The melody, chords and bass were all read from the separate recordings the artist released, so a few notes or timings may be slightly off. The breakdown without bass is left out.",
    sections: [
      (
        "Verse",
        "Emaj9:3 B7:1 Amaj9:3 B9sus4:1 Emaj9:4 Amaj9:3 B9sus4:1 E6:4 B9sus4:3 B7/A♭:1 D♭m9:4 Amaj9:3 B9sus4:1"
      ),
      (
        "Verse, second half",
        "Emaj9:3 B7:1 Amaj9:3 B9sus4:1 Emaj9:4 Amaj9:3 Emaj9/B:1 Emaj9:4 Emaj9/A♭:3 Cdim7:1 D♭m9:4 Amaj9:3 B9sus4:1"
      ),
      ("Pre-chorus", "Emaj9:4 Amaj9:4 Emaj9:4 Amaj9:4 D♭m7:8"),
      (
        "Chorus",
        "Amaj9:4 D♭m7/B:1.5 Emaj9:1.5 F♯m9:3 D♭m11:2 Amaj9:4 D♭m7/B:1.5 Emaj9:1.5 F♯m9:3 D♭m11:2"
      ),
      (
        "Chorus ending",
        "Amaj9:4 D♭m7/B:1.5 Emaj9:1.5 F♯m9:3 D♭m11:2 Amaj9:3 B9sus4:1 D♭m9:4 B♭m7♭5:4 Amaj9:4 B9sus4:4"
      ),
      ("Descending bass section", "D♭m9:4 C:4 B9:4 B♭m7♭5:4 Amaj9:4"),
    ]),
  Song(
    "NO EULOGIES", .jamie, .clear, .measured, tempo: 140,
    url: "https://vocadb.net/S/1009547",
    note:
      "The song swings, so offbeats come late, two thirds of the way through the beat, and only the first of its two verses is written here. All parts are measured from the released separate tracks, and the breakdown is the least certain section.",
    sections: [
      (
        "Verse",
        "E:2 F♯m7:3.5 Dmaj9:2.5 E:2 F♯m7:3.5 Amaj9:2.5 E:2 F♯m7:3.5 Dmaj9:2.5 Amaj9:3.5 E♭m7:4.5"
      ),
      (
        "Chorus",
        "Gmaj9:3.5 Dmaj9:4.5 E:3.5 F♯m9:2 Amaj9:2.5 Dmaj9:3.5 Bm9:4.5 E:3.5 F♯m9:2 Amaj9:2.5"
      ),
      ("Breakdown", "Bm:6 G:2 F♯aug:8 Dmaj7:4 Dmaj7/D♭:4"),
    ]),
  Song(
    "People Posture Play Pretend", .jamie, .clear, .measured, tempo: 163,
    url: "https://vocadb.net/S/432265",
    note:
      "The piano plays short chords that land just before the beat, over a loop that keeps returning to D♭maj9. All parts are measured from the released separate tracks; the bridge is heard only once.",
    sections: [
      (
        "Verse",
        "D♭maj9:2 Cm7:1.5 B♭m9:2.5 Cm7:2 D♭maj9:2 Cm7:1.5 B♭m9:2.5 E♭add9:2 D♭maj9:2 Cm7:1.5 B♭m9:2.5 Cm7:2 D♭maj9:2 E♭add9:1.5 Fm7:1.5 E:1 E♭m11:2"
      ),
      (
        "Chorus",
        "D♭maj9:2 Cm7:1.5 B♭m9:2.5 Cm7:2 D♭maj9:2 Cm7:1.5 B♭m9:2.5 E♭add9:2 D♭maj9:2 Cm7:1.5 B♭m9:2.5 Cm7:2 D♭maj9:2 Cm7:1.5 B♭m9:2.5 E♭add9:2"
      ),
      (
        "Chorus, second half",
        "D♭maj9:2 Cm7:1.5 B♭m9:2.5 Cm7:2 D♭maj9:2 Cm7:1.5 B♭m9:2.5 E♭add9:2 D♭maj9:2 Cm7:1.5 B♭m9:2.5 Cm7:2 D♭maj9:2 E♭add9:1.5 Fm7:1.5 E:1 E♭m11:2"
      ),
      ("Bridge", "Fm:2 E♭6:1.5 Emaj7:4.5 E♭6:2 Dm7♭5:6 D♭maj9:2 Cm7:6 B♭m9:3.5 E♭9sus4:2.5 Fm7:2"),
    ]),
  Song(
    "Manifesto", .jamie, .clear, .measured, tempo: 182,
    url: "https://vocadb.net/S/806043",
    note:
      "The verse runs in groups of 15 beats instead of 16, so it feels as if it jumps ahead; here the last two beats of the verse are left empty. The melody is measured from the released vocal track and the backing parts from the separate instrument tracks.",
    sections: [
      (
        "Verse (two 15-beat halves, last 2 beats empty)",
        "Amaj9:3.5 D♭m7/B:2 Emaj9:9.5 Amaj9:3.5 D♭m7/B:2 Emaj9:11.5"
      ),
      (
        "Pre-chorus",
        "Emaj9:2 A♭7:1.5 D♭m9:4 Amaj9:4.5 D♭m7/B:3 Emaj9:1 Emaj9:2 A♭7:1.5 D♭m9:4 Amaj9:4.5 D♭m7/B:3 Emaj9:1"
      ),
      ("Chorus", "F♯9:3.5 Amaj9:4 Emaj9:8 F♯m9:4 B6:3.5 Emaj9:9"),
      ("Chorus, second half", "F♯9:3.5 Amaj9:4 Emaj9:8 F♯m9:4 B6:3.5 Emaj9:9"),
    ]),
  Song(
    "Strawberry", .jamie, .clear, .measured, tempo: 135,
    url: "https://vocadb.net/S/806042",
    note:
      "The verse has no bass, only a chopped sample; the bass and guitars arrive in the chorus. The melody is measured from the released vocal track and the backing parts from the separate instrument tracks.",
    sections: [
      ("Verse", "A:4 F♯m:4 B:4 D♭m:4 A:4 F♯m:4 B:4 B:2 E9sus4:2"),
      ("Chorus", "Amaj9:4 F♯m9:4 B:4 D♭m9:4 Amaj9:4 F♯m9:4 B:4 Bm7:2 E9sus4:2"),
      ("Chorus, second half", "Amaj9:4 F♯m9:4 B:4 D♭m9:4 F♯m9:4 B:4 Cmaj9:4 D♭m9:4"),
      ("Bridge", "Amaj9:4 D♭m7:4 Emaj9:6 B6:2 Amaj9:4 D♭m7:4 Emaj9:4 E9sus4:2 Bm7:2"),
      ("Bridge, ending", "Amaj9:4 F♯m9:4 B6:4 D♭m9:4 F♯m9:4 D♭m7:4 Emaj9:8"),
    ]),
  Song(
    "Not Quite There", .jamie, .clear, .measured, tempo: 170,
    url: "https://vocadb.net/S/682444",
    note:
      "The melody, chords and bass were all read from the separate recordings the artist released, so a few notes or timings may be slightly off. The bridge is played without a voice.",
    sections: [
      ("Quiet verse", "Dm9:15.5 Fmaj7:14 Em7/B:1 E♭/B♭:1 Dm9:0.5"),
      ("Verse", "Dm9:15.5 Fmaj7:12.5 Fmaj7/G:1.5 Cmaj7:1 D♭m7♭5:1 Dm9:0.5"),
      ("Verse ending", "Dm9:15.5 Fmaj7:7 G9sus4:1 Am7:2.5 A♭maj7:2 Gm9:1.5 C9:2 Fmaj9:0.5"),
      ("Chorus", "Fmaj9:12 Fmaj7/G:1.5 Cmaj7:1 D♭m7♭5:1 Dm9:16 Fmaj9:0.5"),
      ("Chorus ending", "Fmaj9:13.5 Cmaj7:1 E♭maj9:1 Dm9:16 Fmaj7:0.5"),
      ("Second quiet verse", "Dm9:15.5 Cmaj7:8 Am7:2.5 A♭maj7:2 Gm9:1.5 C9:2 Fmaj7:0.5"),
      (
        "Bridge",
        "Cmaj9:7.5 Am7:2 A♭maj7:2 Gm9:2 C7:2 Fmaj9:2 E7:2 Am9:2 D9:2 Fmaj9:2 Dm9:2 Cadd9:2.5 D♭m7:1.5 Dm9:0.5"
      ),
    ]),
  Song(
    "Shiny Chariot", .jamie, .clear, .measured, tempo: 140,
    url: "https://vocadb.net/S/806041",
    note:
      "The piano repeats each chord every three sixteenths, which gives the song its rolling feel. The melody is measured from the released vocal track and the backing parts from the separate instrument tracks.",
    sections: [
      ("Verse", "Amaj7:6 B9sus4:2 A♭m7:6 D♭9sus4:2 Amaj7:6 B9sus4:2 A♭m7:6 D♭9sus4:2"),
      ("Chorus", "F♯m9:4 B9sus4:4 F♯m9:4 B9sus4:4 F♯m9:4 B9sus4:4 F♯m7♭5:4 B:4"),
      ("Chorus, ending", "F♯m7♭5:4 B:4 F♯m7♭5:4 B:4"),
      ("Link before the second chorus", "Dmaj7:8 B9sus4:8"),
    ]),
  Song(
    "Liaison", .jamie, .clear, .measured, tempo: 160,
    url: "https://vocadb.net/S/682448",
    note:
      "The melody, chords and bass were all read from the separate recordings the artist released, so a few notes or timings may be slightly off. The band rests on the first beat of each loop.",
    sections: [
      (
        "Verse",
        "Fmaj9:4 Dm9:3 Am7:2 G6:3 Am9:2 Cmaj7/B:1 Cmaj7:1 Fmaj9:4 Dm9:3 Am7:2 G6:3 Am9:2 Gm9:2"
      ),
      (
        "Second verse",
        "Fmaj9:4 Dm9:3 Am7:2 G6:3 Am9:2 Cmaj7/B:1 Cmaj7:1 Fmaj9:4 Dm9:3 Am7:2 G6:3 Am9:2 Gm9:2"
      ),
      (
        "Chorus",
        "Fmaj9:4 Dm9:3 Am7:2 G6:3 Am9:2 Cmaj7/B:1 Cmaj7:1 Fmaj9:4 Dm9:3 Am7:2 G6:3 Am9:2 Cmaj7/B:1 Cmaj7:1"
      ),
      (
        "Chorus ending",
        "Fmaj9:4 Dm9:3 Am7:2 G6:3 Am9:2 Cmaj7/B:1 Cmaj7:1 Fmaj9:4 Dm9:3 Am7:2 G6:3 Am9:2 Gm9:2"
      ),
      ("Bridge", "Dm9:3.5 G6:4 Dm9:4 G6:3.5 A♭dim7:0.5 Am9:4 B♭maj9:4.5"),
    ]),
  Song(
    "papergirl", .jamie, .clear, .measured, tempo: 122,
    url: "https://vocadb.net/S/912103",
    note:
      "Read from the official separate tracks: synth chords and piano, the bass track, and the voice for the melody. Nobody sings in the second loop, and the E7 in the bridge is the least certain chord.",
    sections: [
      ("Main loop", "Fm7:4 B♭9:4 D♭maj9:4 E♭7:4 Fm7:4 B♭9:4 D♭maj9:4 E♭7:4"),
      ("Second loop", "Fm7:4 F♯6:4 D♭maj9:4 E♭7:4"),
      (
        "Bridge",
        "D♭maj9:2 B♭7/D:2 G/E♭:2 E7:2 Fm7:2 B7:2 B♭7:2 C:2 D♭maj9:2 E9sus4:2 E♭9sus4:2 F♯9:2"
      ),
    ]),
  Song(
    "Ally", .jamie, .clear, .measured, tempo: 110,
    url: "https://vocadb.net/S/425078",
    note:
      "Read from the official separate tracks: synth chords, the bass track, and the lead voice for the melody; nobody sings in the bridge. Bars are counted from the start of the steady 110 BPM part, about 10 seconds in.",
    sections: [
      ("Verse", "B6/F♯:4 A♭m11:4 B6:4 Eadd9:4 B6/F♯:4 A♭m11:4 B6:4 Eadd9:4"),
      ("Pre-chorus", "D♭9sus4:4 Eadd9:4 D♭9sus4:4 Eadd9:2 F♯6:2"),
      (
        "Chorus",
        "Bmaj7:2 Emaj7:2 F♯6:2 A♭m7:2 Bmaj7:2 Emaj7:2 F♯6:2 A♭m7:2 Bmaj9/E♭:2 Emaj7:2 F♯6:2 A♭m7:2 Amaj9:4 F♯9sus4:4"
      ),
      ("Bridge", "Amaj7:8 B7:4 Bmaj7:4 F♯m9:8 D♭9sus4:4 Eadd9:4"),
    ]),
  Song(
    "Asemic Speech", .jamie, .clear, .measured, tempo: 132,
    url: "https://vocadb.net/S/425067",
    note:
      "Read from the official separate tracks: piano for the chords, the bass track, and the lead voice for the melody. The bass holds one note under the verse while the piano rocks between two chords.",
    sections: [
      (
        "Verse",
        "Fadd9/C:2 Cmaj9:2 Fadd9/C:2 Cmaj9:2 Fadd9/C:2 Cmaj9:2 Fadd9/C:2 Cmaj9:2 Fmaj7:2 Em7/F:2 Fmaj7:2 Em7/F:2 Fmaj7:2 Em7/F:2 Fmaj7:2 Em7/F:2"
      ),
      (
        "Chorus",
        "Fmaj7:6 Em7:2 Dm7:2 Cmaj9:2 Fmaj7:2 Em7:2 Dm7:2 Cmaj9:2 Fmaj7:2 Em7:2 Fm7/A♭:2 A9sus4:2 B♭maj9:4"
      ),
      ("Third loop", "G6:8 Fmaj7:8"),
    ]),
  Song(
    "BIRDBRAIN", .jamie, .clear, .measured, tempo: 160,
    url: "https://vocadb.net/S/805916",
    note:
      "The melody, chords and bass were all read from the separate recordings the artist released, so a few notes or timings may be slightly off. The song runs at 160 BPM and the slow bridge at 128 BPM.",
    sections: [
      ("Verse", "Em7:3.5 A9:4.5 Cmaj7/D:3.5 Gmaj9:4.5 Em7:3.5 A9:4.5 Cmaj7/D:3.5 Gmaj9:4.5"),
      ("Pre-chorus", "Dadd9:4 G:4 Dadd9:4 G6:4 Dadd9:4 G6:4 Dadd9:4 G:4"),
      ("Chorus", "Em7:3.5 A9:4.5 Cmaj7/D:3.5 Gmaj9:4.5 Em7:3.5 A9:4.5 Cmaj7/D:3.5 Gmaj9:4.5"),
      (
        "Second half of chorus",
        "Em7:3.5 A9:4.5 Am7:2 D7(♭9):2 Gmaj9:4 Em7:3.5 A9:4.5 Cmaj7/D:4 Gmaj9:4"
      ),
      ("Chorus ending", "Cmaj7/D:4 Gmaj7:4 Cmaj7/D:4 Gmaj7:4"),
      (
        "Slow bridge, first part (128 BPM)",
        "Em7:4 E♭maj7:4 Dm7:4 D♭maj7:4 Cmaj7:4 Bm7:4 Am7:4 Cmaj7/D:2 E♭maj7:2"
      ),
      (
        "Slow bridge, second part (128 BPM)",
        "Em7:4 E♭maj7:4 Dm7:4 G:4 Am7:2 Em7:2 Cmaj7/D:4 Am7:2 Em7:2 D7(♭13):4"
      ),
    ]),
  Song(
    "Ballroom", .jamie, .clear, .measured, tempo: 114,
    url: "https://vocadb.net/S/425079",
    note:
      "Read from the official separate tracks: piano and synth chords, the bass track, and the voice for the melody, with a swung beat. Bars are counted from about 26 seconds in, after a short opening, and the middle section is piano and voice without bass.",
    sections: [
      (
        "Verse",
        "E♭maj7:4 Dm7:4 Cm7:4 C9sus4:2.5 Cm7:1 Dm7:.5 E♭maj7:4 Dm7:4 Cm7:4 C9sus4:2.5 Cm7:1 Dm7:.5"
      ),
      (
        "Chorus",
        "E♭maj7:4 Dm7:4 C9:4 C9sus4:2.5 Cm7:1 Dm7:.5 E♭maj7:4 Dm7:4 Cm7:4 C9sus4:2.5 Cm7:1 Dm7:.5"
      ),
      (
        "Middle section",
        "E♭:6.5 F6:1.5 Gm7:3.5 A♭maj7:4.5 E♭:3.5 Cm11:2.5 F♯7:2 Gm7:3.5 A♭maj7:4.5"
      ),
    ]),
  Song(
    "Bittersweet", .jamie, .clear, .measured, tempo: 126,
    url: "https://vocadb.net/S/425080",
    note:
      "Read from the official separate tracks (bass, synths, strings) with the melody measured from the lead voice track. Most chords in the chorus arrive half a beat before the bar line.",
    sections: [
      (
        "Verse",
        "B♭m7:2 Bmaj7:1.5 F♯maj7:3.5 D♭maj9:3 E♭m7:1 Em7:1 Fm7:1.5 Adim7:1.5 B♭m7:3 Gm7♭5:2 F♯maj7:3 D♭maj9:3 E♭m7:1 Em7:1 Fm7:1.5 Adim7:1.5 B♭m7:1"
      ),
      (
        "Chorus",
        "B♭m7:2.5 Gm7♭5:1 F♯maj7:7 D♭6/A♭:1 D♭:4 B♭m7:3 Gm7♭5:1 F♯maj7:7 D♭6/A♭:1 D♭:4 B♭m7:0.5"
      ),
      ("Late section", "F♯6:10 Fm/A♭:1.5 D♭maj7:4 B♭m9:2.5 Gm7♭5:1.5 F♯6:4 F:4 B♭m7:4 E♭9:0.5"),
    ]),
  Song(
    "Close", .jamie, .clear, .measured, tempo: 120,
    url: "https://vocadb.net/S/425081",
    note:
      "Read from the official separate tracks: synth chords and soft synth pads, the bass track, and the lead voice for the melody.",
    sections: [
      ("Verse", "Fmaj7:4 G:4 Em7:4 Fmaj7:4"),
      ("Chorus", "Fmaj7:2 Fmaj7/C:2 Fmaj7:4 G:4 Em7:4 Fmaj7:2 Fmaj7/C:2 Fmaj7:4 G:4 Em7:4"),
      ("Bridge, first part", "Dm7:4 Em7:4 Fmaj7:5.5 G6:2.5"),
      ("Bridge, falling bass", "Am7:4 A♭maj7:4 G7:4 F♯m7♭5:4 Fmaj7:4 G6:4 Dm7:8"),
    ]),
  Song(
    "Do No Harm (Atrial Mix)", .jamie, .clear, .measured, tempo: 130,
    url: "https://vocadb.net/S/868170",
    note:
      "A house version of the song: short chords repeat every three sixteenths while the bass changes underneath, and the breakdown thins them out to two notes. All parts are measured from the released separate tracks.",
    sections: [
      ("Main loop", "Cm9:6 E♭maj7:2 F9sus4:6 G9sus4:2 Cm9:6 F9sus4:2 B♭maj9:5.5 Bm7:2.5"),
      ("Breakdown loop", "Cm9:4 E♭maj7:4 G9sus4:6 Bm7:2 Cm9:4 E♭maj7:4 G9sus4:6 G7/B:2"),
      (
        "Main loop, last time", "Cm9:6 E♭maj7:2 F9sus4:6 G9sus4:2 Cm9:6 F9sus4:2 B♭maj9:5.5 Bm7:2.5"
      ),
    ]),
  Song(
    "Do No Harm (Ventricular Mix)", .jamie, .clear, .measured, tempo: 176,
    url: "https://vocadb.net/S/868172",
    note:
      "The band version: the main loop lasts 16 bars, so it is split into two halves of 8. All parts are measured from the released separate tracks; the verse ending and the bridge happen only once.",
    sections: [
      ("Main loop, first half", "Cm9:11.5 E♭maj7:4.5 F9sus4:11.5 Gm11:4.5"),
      ("Main loop, second half", "Cm9:11.5 F9sus4:4.5 B♭maj9:11.5 Bm7:4.5"),
      ("Verse, last part (no bass plays)", "Cm:8 D7:8 Fadd9:8 G7:8"),
      ("Bridge, first part", "E♭maj7:14 F9sus4:2 B♭maj7:11.5 Bm7:4.5"),
      ("Bridge, second part", "Cm9:8 F:8 B♭maj7:8 E♭maj7:8"),
      ("Bridge, ending", "Am7♭5:8 D7:8 G9sus4:8 G7:8"),
    ]),
  Song(
    "Ego Renegade Boy", .jamie, .clear, .measured, tempo: 186,
    url: "https://vocadb.net/S/920553",
    note:
      "Measured from the separate instrument and voice tracks the artists released. The last chorus is the same music a semitone higher. The verse is mostly bass, voice and drums, so it has no section here.",
    sections: [
      ("Pre-chorus", "Em7♭5:8 A:8"),
      (
        "Chorus",
        "B♭maj7:2 A7:1.5 Dm9:4 B♭maj7:2.5 A7:1.5 Dm7:2 Cm7:2 B♭maj7:2.5 A7:1.5 Dm9:2 G9:2 B♭maj7:2.5 A7:1.5 Dm9:4 B♭maj7:0.5"
      ),
      (
        "Chorus, second half",
        "B♭maj7:3.5 A7:4.5 Dm7:3.5 Cm7:2 F9sus4:2 Gm6:4 A7:4.5 B♭maj7:2 A7:1.5 Dm9:4.5"
      ),
    ]),
  Song(
    "Encore", .jamie, .clear, .measured, tempo: 111,
    url: "https://vocadb.net/S/389813",
    note:
      "One loop of soft A♭maj9 chords runs through nearly the whole song, and two singers trade lines on top of it. All parts are measured from the released separate tracks; the bridge is heard only once.",
    sections: [
      (
        "Verse",
        "A♭maj9:4 Gm7:2 B♭9sus4:2 A♭maj9:4 Gm7:2 C9sus4:2 A♭maj9:4 Gm7:2 B♭9sus4:2 A♭maj9:4 B♭9sus4:4"
      ),
      (
        "Verse, second half (two singers)",
        "A♭maj9:4 Gm7:2 B♭9sus4:2 A♭maj9:4 Gm7:2 C9sus4:2 A♭maj9:4 Gm7:2 B♭9sus4:2 A♭maj9:4 B♭9sus4:4"
      ),
      (
        "Chorus",
        "A♭maj9:4 Gm7:2 B♭9sus4:2 A♭maj9:4 Gm7:2 C9sus4:2 A♭maj9:4 Gm7:2 B♭9sus4:2 A♭maj9:4 B♭9sus4:4"
      ),
      ("Bridge", "Cm9:3.5 D♭maj7:4 Gm7:4.5 A♭maj9:2 B♭7:2 Cm9:3.5 D♭maj7:4 Gm7:4.5 A♭maj9:4"),
    ]),
  Song(
    "Gentle Heart", .jamie, .clear, .measured, tempo: 118,
    url: "https://vocadb.net/S/425066",
    note:
      "Read from the official separate tracks: piano for the chords, the bass track, and the voice track for the melody. The second loop has only chopped-up voice, so no melody is given there.",
    sections: [
      ("Main loop", "F♯maj9:4 Fm7:4 E♭m9:8"),
      ("Main loop, end variation", "Fm7:4 A♭6:3 Adim7:1 B♭m7:4 F♯maj9:4 Fm7:4 E♭m9:8 F♯maj9:4"),
      ("Second loop", "F♯maj9:4 Fm7:4 A♭6:3 Adim7:1 B♭m7:4"),
    ]),
  Song(
    "Greatsword / Love as Fire", .jamie, .clear, .measured, tempo: 140,
    url: "https://vocadb.net/S/425077",
    note:
      "Read from the official separate tracks: synth chords for the chords, the bass track, and the voice for the melody. Bars are counted from the start of the steady 140 BPM part, about 22 seconds in; there is no bass in the outro.",
    sections: [
      ("Verse", "Dmaj9:1.5 F♯m9:6.5 Dmaj9:1.5 F♯m9:6.5 Dmaj9:1.5 F♯m9:6.5 Dmaj9:1.5 F♯m9:6.5"),
      (
        "Chorus",
        "Dmaj9:3 F♯m7/E:1 Amaj9:3 F♯7/B♭:1 Bm7:3 E9sus4:1 F♯m9:3 F♯m9/D♭:1 Dmaj9:3 F♯m7/E:1 Amaj9:3 F♯7/B♭:1 Bm7:3 E9sus4:1 F♯m9:3 F♯m9/D♭:1"
      ),
      ("Outro", "Dmaj9:4 Amaj9:4 Dmaj7:4 F♯m9:4 Dmaj9:4 Amaj9:4 Bm7:4 E7:4"),
    ]),
  Song(
    "Gummyworm", .jamie, .clear, .measured, tempo: 158,
    url: "https://vocadb.net/S/425076",
    note:
      "Read from the official separate tracks: piano for the chords, the bass track, and the lead voice for the melody. The whole song repeats this four-bar loop, and G7, Dm9 and Em7 each come in early.",
    sections: [
      ("Verse", "Fmaj7:3.5 G7:4 Dm9:7 Em7:1.5 Fmaj7:3.5 G7:4 Dm9:7 Em7:1.5"),
      ("Chorus", "Fmaj7:3.5 G7:4 Dm9:7 Em7:1.5 Fmaj7:3.5 G7:4 Dm9:7 Em7:1.5"),
    ]),
  Song(
    "Nothing (with You)", .jamie, .clear, .measured, tempo: 115,
    url: "https://vocadb.net/S/425064",
    note:
      "Read from the official separate tracks: piano for the chords (synth chords in the ending), the bass track, and the voice for the melody; nobody sings in the ending. The second chord of each bar comes in early, on the half beat before beat 3.",
    sections: [
      ("Verse", "Cmaj7/D:1.5 Gmaj9:2.5 Cmaj7/D:1.5 Gmaj9:2.5 Am7:1.5 Em9:2.5 Am7:1.5 Em9:2.5"),
      (
        "Chorus",
        "Cmaj7/D:1.5 Gmaj9:2.5 Cmaj7/D:1.5 Gmaj9:2.5 Am7:1.5 Em9:2.5 Am7:1.5 Em9:2.5 Cmaj7/D:1.5 Gmaj9:2.5 Cmaj7/D:1.5 Gmaj9:2.5 Am7:1.5 Em9:2.5 Am7:1.5 Em9:2.5"
      ),
      (
        "Bridge",
        "Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Cmaj7/D:1.5 G:0.5 Am7:1.5 Bm7:1.5 Em7/D:5"
      ),
      (
        "Ending",
        "Em7/D:7.5 Cmaj7:1.5 D6:2.5 B:1.5 Emaj7:2.5 Bm7:1.5 B♭maj7:1.5 Am7:1.5 A♭maj7:3 Gmaj7:1"
      ),
    ]),
  Song(
    "Paisley Patterns", .jamie, .clear, .measured, tempo: 116,
    url: "https://vocadb.net/S/425073",
    note:
      "Read from the official separate tracks: synth chords, the bass track, and the lead voice for the melody; nobody sings in the bridge. In the chorus the synth plays each chord half a beat early while the bass stays on the beat, and chords written B♭9sus4 have no clear third.",
    sections: [
      (
        "Verse",
        "A♭maj7:3.5 D♭maj7:2.5 B♭9sus4:1.5 A♭maj7:2.5 Fm9:1.5 D♭maj7:2.5 B♭9sus4:1 Am:1 A♭maj7:2 Fm9:1.5 D♭maj7:2.5 B♭9sus4:1.5 A♭maj7:2.5 Fm9:1.5 D♭maj7:2.5 B♭9sus4:1 Am:1"
      ),
      (
        "Chorus",
        "A♭maj7:3.5 D♭maj7:2 B♭9sus4:2 A♭maj7:2 Fm9:2 D♭maj7:2 B♭9sus4:1.5 Am:1 A♭maj7:1.5 Fm9:2 D♭maj7:2 Emaj7:2 Fm7:2 B♭:2 D♭maj7:2 B♭9sus4:1.5 Am:1"
      ),
      (
        "Bridge",
        "A♭maj7:4 Fm9:1.5 E♭:2.5 D♭maj9:1.5 A♭maj7:2.5 Fm9:1.5 E♭:2.5 D♭maj7:3.5 Dm7:4 E♭:8.5"
      ),
    ]),
  Song(
    "Second Hello", .jamie, .clear, .measured, tempo: 135,
    url: "https://vocadb.net/S/425065",
    note:
      "Read from the official separate tracks: piano or synth chords, the bass track, and the voice for the melody (nobody sings in the opening or the closing loop). The piano opening runs at 121 BPM; the main part runs at 135 BPM and its bars are counted from about 34 seconds in.",
    sections: [
      (
        "Piano opening (121 BPM)",
        "E♭maj7:4 Dm7:2 D♭maj7:2 Cm7:6 F7:2 B♭maj9:3 Cm7:1 Gm9:3 Em7♭5:1 E♭maj7:8"
      ),
      (
        "Verse",
        "E♭maj9:1.5 Dm7:.5 E♭maj9:1.5 Dm7:.5 E♭maj9:1.5 Dm7:2.5 E♭maj9:1.5 Dm7:.5 E♭maj9:1.5 Dm7:.5 E♭maj9:1.5 Dm7:2.5 Cm11:1.5 B♭maj9:.5 Cm11:1.5 B♭maj9:.5 Cm11:1.5 B♭maj9:2.5 Cm11:1.5 B♭maj9:.5 Cm11:1.5 B♭maj9:.5 Cm11:1.5 B♭maj9:2.5"
      ),
      (
        "Verse, second time",
        "E♭maj9:1.5 Dm7:.5 E♭maj9:1.5 Dm7:.5 E♭maj9:1.5 Dm7:2.5 E♭maj9:1.5 Dm7:.5 E♭maj9:1.5 Dm7:.5 E♭maj9:1.5 Dm7:2.5 Cm11:1.5 B♭maj9:.5 Cm11:1.5 B♭maj9:.5 Cm11:1.5 B♭maj9:2.5 Cm11:1.5 B♭maj9:6.5"
      ),
      (
        "Closing loop",
        "E♭maj9:1.5 Dm7:2.5 E♭maj9:1.5 Dm7:2.5 E♭maj9:1.5 Dm7:2.5 E♭maj9:1.5 Dm7:2.5 Cm11:1.5 B♭maj9:2.5 Cm11:1.5 B♭maj9:2.5 Cm11:1.5 B♭maj9:2.5 Cm11:1.5 B♭maj9:2.5"
      ),
    ]),
  Song(
    "Static", .jamie, .clear, .measured, tempo: 190,
    url: "https://vocadb.net/S/793121",
    note:
      "Measured from the separate instrument and voice tracks and the tempo map the artists released. Bar numbers count 4 beats each from the start of the file, so parts after the first 3/4 passage start on a quarter bar.",
    sections: [
      ("Quiet section", "E♭:4 F:4 Dm:2 A♭7/F♯:2 Gm7:4 Cm7:4 Bmaj7:4 B♭maj9:4 G7:4"),
      ("Quiet section, second half", "E♭maj7:4 F6:4 D7:2 A♭maj7:2 Gm7:4 Cm9:8 B:8"),
      (
        "Chorus",
        "Cm9:2 F9sus4:2 B♭maj9:4 Cm9:2 F9sus4:2 B♭maj9:4 Cm9:2 F9sus4:2 B♭maj9:4 E♭maj7:2 Bmaj9:2 B♭maj9:4"
      ),
      (
        "Chorus, second half",
        "Cm9:2 F9sus4:2 B♭maj9:4 Cm9:2 F9sus4:2 B♭maj9:4 Cm9:2 F9sus4:2 B♭maj9:4 E♭maj7:2 Bmaj9:2 B♭maj9:4"
      ),
      ("Waltz section (3/4)", "Cm7:3 F9sus4:3 B♭maj7:3 E♭maj9:3 Am7♭5:3 D:3 G7:6"),
    ]),
  Song(
    "one small moment of silence", .jamie, .clear, .measured, tempo: 112,
    url: "https://vocadb.net/S/685301",
    note:
      "The sung melody comes from the artist's own vocal project file, and the chords and bass from the official separate tracks. In the first half of the verse there is only one repeated guitar note over the bass, then piano and synth chords come in.",
    sections: [
      (
        "Verse",
        "B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:1.5 D♭maj9:0.5"
      ),
      ("Pre-chorus", "D♭maj9:3.5 B♭9sus4:4 Cm7:4 F9:4 Fm9:4 B♭7(♯5):4.5"),
      (
        "Chorus",
        "B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2 B♭9sus4:2 E♭maj9:2"
      ),
    ]),
  Song(
    "some more of that song", .jamie, .clear, .measured, tempo: 130,
    url: "https://vocadb.net/S/827105",
    note:
      "Made with smots gaming. The sung melody comes from the vocal project file, and the piano, synth chords and bass were read from the official separate tracks; many chords arrive half a beat before or after the beat.",
    sections: [
      (
        "Verse",
        "E♭maj7:1.5 Dm7:1.5 Cm7:5 F9:1.5 Gm7:1.5 Cm7:1.5 E♭maj7:1.5 Bmaj9/F:1 B♭maj7:1 E♭maj7:1.5 Dm7:1.5 Cm7:5 F9:1.5 Gm7:1.5 Cm7:1.5 E♭maj7:1.5 F9sus4:1 F7:1"
      ),
      ("Pre-chorus", "Emaj7:1.5 E♭maj7:6.5 Dm7:1.5 Cm9:6.5 Emaj7:1.5 E♭maj7:6.5 E♭maj7/F:8"),
      (
        "Chorus",
        "E♭maj9:1.5 Dm7:1.5 Cm9:5 F9:1.5 Gm7:1.5 Cm9:1.5 E♭maj9:1.5 Bmaj9/F:1 B♭maj9:1 E♭maj9:1.5 Dm7:1.5 Cm9:5 F9:1.5 Gm7:1.5 Cm9:1.5 E♭maj9:1.5 Fm7:1 B♭9sus4:1"
      ),
    ]),
  Song(
    "エビチャーハン! (You're Telling Me A SHRIMP Fried This Rice?!)", .jamie, .clear, .measured,
    tempo: 125,
    url: "https://vocadb.net/S/562000",
    note:
      "The whole band moves together in short, bouncy chords, and the main loop comes back almost unchanged each time. The melody is measured from the released vocal track and the backing parts from the separate instrument tracks.",
    sections: [
      (
        "Main loop",
        "Dm9:2 Gm9:2 C9sus4:2 Fmaj9:1.5 Dm9:2.5 Gm9:2 C9sus4:2 Fmaj9:1.5 Dm9:2.5 Gm9:2 C9sus4:2 Fmaj9:1.5 Dm9:2.5 Gm9:2 C9sus4:4"
      ),
      (
        "Second loop",
        "Gm9:2 C:2 G9sus4:2 C:2 Fmaj9:3.5 Dm9:2.5 E♭maj9:2 B♭maj9:4 Bm7♭5:4 C:4 C9sus4:4"
      ),
    ]),
  Song(
    "DREAM DIARY", .jamie, .rough, .measured, tempo: 150,
    url: "https://vocadb.net/S/1009548",
    note:
      "Heavy guitars blur the chords, so trust the bass notes more than the chord types; all parts are measured from the released separate tracks. The verses are rapped over one bass riff, so only the choruses are written here.",
    sections: [
      ("Chorus", "E:2 F♯9sus4:6 Amaj9:8 A♭m7:8 D♭add9:8"),
      ("Last chorus", "Emaj7:6 F♯9sus4:2 Amaj9:8 A♭m7:8 D♭add9:8"),
      ("Last chorus, second half", "F♯m9:3.5 Emaj9:4.5 Amaj9:8 A♭m7:8 D♭add9:8"),
    ]),
]
