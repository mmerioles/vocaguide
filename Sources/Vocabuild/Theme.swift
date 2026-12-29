import SwiftUI
import VocabuildCore

enum Theme {
  static let background = Color(red: 0.098, green: 0.090, blue: 0.102)
  static let panel = Color(red: 0.145, green: 0.133, blue: 0.149)
  static let line = Color(red: 0.255, green: 0.231, blue: 0.259)
  static let text = Color(red: 0.957, green: 0.933, blue: 0.929)
  static let quiet = Color(red: 0.706, green: 0.667, blue: 0.682)
  static let red = Color(red: 0.898, green: 0.263, blue: 0.369)
  static let pink = Color(red: 0.973, green: 0.627, blue: 0.671)

  static func color(for part: Part) -> Color {
    switch part {
    case .keys: Color(red: 0.55, green: 0.66, blue: 0.86)
    case .bass: Color(red: 0.48, green: 0.74, blue: 0.64)
    case .lead: red
    case .drums: Color(red: 0.86, green: 0.72, blue: 0.46)
    }
  }
}

/// A tapering curl, after Teto's twin drills.
struct Drill: Shape {
  func path(in rect: CGRect) -> Path {
    var path = Path()
    let turns = 5
    let height = rect.height / CGFloat(turns)
    for turn in 0..<turns {
      let width = rect.width * (1 - CGFloat(turn) / CGFloat(turns + 1))
      let left = rect.midX - width / 2
      let top = rect.minY + CGFloat(turn) * height
      path.move(to: CGPoint(x: left, y: top + height * 0.15))
      path.addQuadCurve(
        to: CGPoint(x: left + width, y: top + height * 0.45),
        control: CGPoint(x: rect.midX, y: top - height * 0.1))
      path.addQuadCurve(
        to: CGPoint(x: left + width * 0.1, y: top + height * 0.95),
        control: CGPoint(x: rect.midX + width * 0.2, y: top + height * 1.25))
      path.closeSubpath()
    }
    return path
  }
}

struct Panel<Content: View>: View {
  @ViewBuilder let content: Content

  var body: some View {
    VStack(alignment: .leading, spacing: 12) { content }
      .padding(18)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(Theme.panel, in: RoundedRectangle(cornerRadius: 10))
  }
}

struct Page<Content: View>: View {
  let title: String
  let subtitle: String
  @ViewBuilder let content: Content

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 22) {
        VStack(alignment: .leading, spacing: 6) {
          Text(title).font(.system(size: 30, weight: .bold))
          Text(subtitle).font(.title3).foregroundStyle(Theme.quiet)
        }
        content
      }
      .frame(maxWidth: 760, alignment: .leading)
      .padding(32)
      .frame(maxWidth: .infinity)
    }
    .background(Theme.background)
  }
}

struct EvidenceLabel: View {
  let evidence: Evidence

  var body: some View {
    Label(evidence.rawValue, systemImage: symbol)
      .font(.caption)
      .foregroundStyle(evidence == .idea ? Theme.quiet : Theme.pink)
  }

  private var symbol: String {
    switch evidence {
    case .said: "quote.opening"
    case .file: "doc.text"
    case .measured: "waveform"
    case .listener: "person.2"
    case .idea: "lightbulb"
    }
  }
}

struct SourceLinks: View {
  let sources: [Source]

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      ForEach(sources) { source in
        Link(destination: source.url) {
          Label(source.title, systemImage: "arrow.up.right.square")
        }
        .foregroundStyle(Theme.pink)
      }
    }
  }
}
