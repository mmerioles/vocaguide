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
  case paper = "Write"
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

public struct Lesson: Identifiable, Sendable {
  public let id: String
  public let title: String
  public let goal: String
  public let why: String
  public let evidence: Evidence
  public let steps: [Step]
  public let doneWhen: String
  public let exampleIDs: [String]
  public let sources: [Source]

  init(
    _ id: String, _ title: String, goal: String, why: String, evidence: Evidence, steps: [Step],
    doneWhen: String, examples: [String] = [], sources: [Source] = []
  ) {
    self.id = id
    self.title = title
    self.goal = goal
    self.why = why
    self.evidence = evidence
    self.steps = steps
    self.doneWhen = doneWhen
    self.exampleIDs = examples
    self.sources = sources
  }
}

public struct Stage: Identifiable, Sendable {
  public let id: Int
  public let title: String
  public let outcome: String
  public let lessons: [Lesson]
}
