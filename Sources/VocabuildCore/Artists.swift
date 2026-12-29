public struct Fact: Sendable {
  public let text: String
  public let evidence: Evidence
}

public struct Artist: Identifiable, Sendable {
  public let id: String
  public let name: String
  public let reading: String
  public let summary: String
  public let facts: [Fact]
  public let studyLessonIDs: [String]
  public let sources: [Source]
}

public struct Trait: Identifiable, Sendable {
  public let id: String
  public let title: String
  public let text: String
  public let evidence: Evidence
  public let lessonID: String
  public let exampleID: String?
}

public let artists: [Artist] = [
  Artist(
    id: "nihoshika", name: "にほしか", reading: "Nihoshika",
    summary: "Short, wordy songs over restless minor harmony, with the voice right up front.",
    facts: [
      Fact(
        text: "Two of the three songs released as MIDI centre on C, with minor ninth chords.",
        evidence: .file),
      Fact(
        text: "Each of those loops steps outside the key at least once.", evidence: .file),
      Fact(
        text: "Melodies favour repeated notes and small steps, often in 16ths.", evidence: .file),
      Fact(
        text: "Median song length is 2:10. Jamie Paige's is 3:43 and Haraguchi's 2:37.",
        evidence: .measured),
      Fact(
        text: "Titles pun: いえない means both “can't say” and “won't heal”.", evidence: .said),
      Fact(
        text: "Works in REAPER. Kurousagi plays the guitar on アガリ症 and レイトネス.",
        evidence: .said),
      Fact(
        text:
          "No interview, plugin list or tuning method turned up, so those lessons borrow from others.",
        evidence: .idea),
      Fact(
        text: "Many lyrics deal with anxiety and self-blame. A few mention suicidal thoughts.",
        evidence: .idea),
    ],
    studyLessonIDs: ["night", "door", "drop", "passing", "hook", "words", "layers"],
    sources: [
      Links.sad, Links.lateness, Links.ienai, Links.room, Links.roomMIDI, Links.roomStems,
      Links.lyricMIDI, Links.latenessFiles, Links.nihoshikaPage,
    ]),
  Artist(
    id: "jamie", name: "Jamie Paige", reading: "she/it",
    summary: "Jazz-coloured harmony inside loud, bright pop, with a carefully tuned Teto.",
    facts: [
      Fact(text: "Works in Logic Pro with mostly stock tools.", evidence: .said),
      Fact(text: "Finishes one full chorus first, then builds outward.", evidence: .said),
      Fact(
        text: "Machine Love is in E♭ major at 175 BPM, from the artist's own file name.",
        evidence: .file),
      Fact(
        text: "Teto's note transitions are set to zero in ROT FOR CLOUT.", evidence: .file),
      Fact(text: "Themes return across songs and attach to characters.", evidence: .said),
      Fact(
        text: "Names Haraguchi's work, above all イガク, as a massive influence on ROT FOR CLOUT.",
        evidence: .said),
    ],
    studyLessonIDs: ["bright", "tuning", "quarter", "sections", "chorusfirst"],
    sources: [
      Links.machineLove, Links.rotForClout, Links.rotNotes, Links.jamieStems,
      Links.jamieInterview, Links.jamiePitch,
    ]),
  Artist(
    id: "haraguchi", name: "原口沙輔", reading: "Haraguchi Sasuke",
    summary: "Ordinary sounds pushed until they become instruments, arranged with nerve.",
    facts: [
      Fact(
        text: "Works in Ableton Live, and says its own devices are nearly enough.", evidence: .said),
      Fact(
        text: "Often writes harmony, melody and bass first, and drums last.", evidence: .said),
      Fact(
        text: "Imagines a sound, finds the nearest sample, and processes toward it.",
        evidence: .said),
      Fact(
        text: "Upsets the groove before a chorus so the landing feels plain and strong.",
        evidence: .said),
      Fact(
        text: "イガク uses five and six-note chords, changing about once a bar.", evidence: .file),
      Fact(
        text: "Draws Teto's pitch by hand in OpenUtau, but keeps Miku close to default.",
        evidence: .said),
    ],
    studyLessonIDs: ["dodge", "drumslast", "snare", "room", "chops", "break"],
    sources: [
      Links.hitoMania, Links.igaku, Links.igakuFiles, Links.thirtyMinutes, Links.haraguchiTips,
      Links.haraguchiInterview, Links.haraguchiGroove,
    ]),
]

/// What the artists have in common, phrased so the listener can agree or disagree.
public let traits: [Trait] = [
  Trait(
    id: "ache", title: "Sweet chords with an ache",
    text:
      "Minor ninths appear in にほしか's C minor songs and at the start of the Machine Love chorus.",
    evidence: .file, lessonID: "ninth", exampleID: "ninth"),
  Trait(
    id: "strange", title: "One strange moment in a simple loop",
    text: "にほしか and Haraguchi both reach for G–B–E♭, a chord with no clear home.",
    evidence: .file, lessonID: "augmented", exampleID: "augmented"),
  Trait(
    id: "turn", title: "A quick turn out of the key",
    text: "B♭m9 to E♭7 closes one にほしか loop, and the Machine Love chorus takes a similar turn.",
    evidence: .file, lessonID: "door", exampleID: "door"),
  Trait(
    id: "voice", title: "A voice that is proudly a machine",
    text: "All three have written for Teto, and none of them needs the voice to pass as human.",
    evidence: .idea, lessonID: "tuning", exampleID: nil),
  Trait(
    id: "contrast", title: "Cute surface, heavy feeling",
    text: "Playful sounds and wordplay sit on top of anxious or desperate lyrics.",
    evidence: .idea, lessonID: "words", exampleID: nil),
  Trait(
    id: "restless", title: "Restless detail",
    text: "Quick 16ths, late offbeats and odd sounds keep a short loop from feeling repeated.",
    evidence: .idea, lessonID: "swing", exampleID: "swung"),
]

public func lesson(_ id: String) -> Lesson? {
  allLessons.first { $0.id == id }
}
