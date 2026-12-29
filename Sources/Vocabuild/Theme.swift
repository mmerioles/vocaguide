import SwiftUI
import VocabuildCore

enum Theme {
  static let background = Color(red: 0.110, green: 0.114, blue: 0.122)
  static let panel = Color(red: 0.153, green: 0.157, blue: 0.169)
  static let line = Color(red: 0.263, green: 0.271, blue: 0.290)
  static let text = Color(red: 0.925, green: 0.929, blue: 0.937)
  static let quiet = Color(red: 0.667, green: 0.678, blue: 0.702)
  static let accent = Color(red: 0.545, green: 0.690, blue: 0.851)
  static let warning = Color(red: 0.918, green: 0.725, blue: 0.459)

  static func color(for part: Part) -> Color {
    switch part {
    case .keys: Color(red: 0.55, green: 0.66, blue: 0.86)
    case .bass: Color(red: 0.48, green: 0.74, blue: 0.64)
    case .lead: Color(red: 0.80, green: 0.66, blue: 0.86)
    case .drums: Color(red: 0.86, green: 0.72, blue: 0.46)
    }
  }
}

/// Lifts a little under the pointer and gives when pressed.
struct SoftPress: ButtonStyle {
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @State private var isHovered = false

  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .brightness(isHovered ? 0.035 : 0)
      .scaleEffect(configuration.isPressed && !reduceMotion ? 0.98 : 1)
      .animation(.snappy(duration: 0.18), value: configuration.isPressed)
      .animation(.easeOut(duration: 0.15), value: isHovered)
      .onHover { isHovered = $0 }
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
      .foregroundStyle(evidence == .idea ? Theme.quiet : Theme.accent)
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
        .foregroundStyle(Theme.accent)
      }
    }
  }
}
