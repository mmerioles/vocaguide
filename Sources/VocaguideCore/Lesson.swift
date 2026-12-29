import Foundation

public enum Evidence: String, Sendable {
  case said = "The artist said this"
  case file = "Read from the artist's files"
  case measured = "Measured from audio"
  case listener = "Listeners and critics"
  case idea = "This app's idea"
}

public enum Tool: String, Sendable {
  case ears = "Listen"
  case live = "Ableton"
  case synthV = "Synth V"
}

public struct Step: Sendable {
  public let tool: Tool
  public let text: String

  public init(_ tool: Tool, _ text: String) {
    self.tool = tool
    self.text = text
  }
}

public struct Source: Identifiable, Sendable {
  public let title: String
  public let url: URL
  public var id: URL { url }

  public init(_ title: String, _ address: String) {
    guard let url = URL(string: address) else { preconditionFailure("Bad address: \(address)") }
    self.title = title
    self.url = url
  }
}

/// Where the idea shows up in the artists' music.
public struct Heard: Sendable {
  public let text: String
  public let evidence: Evidence
  public let sources: [Source]

  init(_ evidence: Evidence, _ text: String, _ sources: Source...) {
    self.text = text
    self.evidence = evidence
    self.sources = sources
  }
}

public struct Question: Sendable {
  public let text: String
  public let options: [String]
  public let answer: Int
  public let because: String

  init(_ text: String, _ options: [String], answer: Int, because: String) {
    self.text = text
    self.options = options
    self.answer = answer
    self.because = because
  }
}

/// One idea, one thing to try, and one question.
public struct Lesson: Identifiable, Sendable {
  public let id: String
  public let deck: DeckID
  public let title: String
  public let idea: String
  public let exampleIDs: [String]
  public let heard: Heard?
  public let tryIt: Step
  public let question: Question

  init(
    _ id: String, _ deck: DeckID, _ title: String, _ idea: String, examples: [String] = [],
    heard: Heard? = nil,
    tryIt: Step, question: Question
  ) {
    self.id = id
    self.deck = deck
    self.title = title
    self.idea = idea
    self.exampleIDs = examples
    self.heard = heard
    self.tryIt = tryIt
    self.question = question
  }
}

public struct Stage: Identifiable, Sendable {
  public let id: Int
  public let title: String
  public let outcome: String
  public let lessons: [Lesson]
}
