public enum DeckID: String, CaseIterable, Sendable {
  case nihoshika, jamie, haraguchi, basics
}

public struct Deck: Identifiable, Sendable {
  public let id: DeckID
  public let name: String
  public let summary: String
  public let sources: [Source]

  public var lessons: [Lesson] { allLessons.filter { $0.deck == id } }
}

public let decks = [
  Deck(
    id: .nihoshika, name: "にほしか",
    summary: "Restless minor chords, quick repeated notes, and short songs.",
    sources: [
      Links.sad, Links.lateness, Links.ienai, Links.room, Links.roomMIDI, Links.roomStems,
      Links.lyric, Links.lyricMIDI, Links.latenessFiles, Links.nihoshikaPage,
    ]),
  Deck(
    id: .jamie, name: "Jamie Paige",
    summary: "Jazzy chords in loud, bright pop, with a carefully tuned Teto.",
    sources: [
      Links.machineLove, Links.rotForClout, Links.rotNotes, Links.jamieStems,
      Links.jamieInterview, Links.jamiePitch,
    ]),
  Deck(
    id: .haraguchi, name: "原口沙輔",
    summary: "Ordinary sounds pushed until they become instruments.",
    sources: [
      Links.hitoMania, Links.igaku, Links.igakuFiles, Links.thirtyMinutes, Links.haraguchiTips,
      Links.haraguchiInterview, Links.haraguchiGroove,
    ]),
  Deck(
    id: .basics, name: "Basics", summary: "The ideas all three artists build on.", sources: []),
]

public func lesson(_ id: String) -> Lesson? {
  allLessons.first { $0.id == id }
}
