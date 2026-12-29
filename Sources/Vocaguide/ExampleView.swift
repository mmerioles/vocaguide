import SwiftUI
import VocaguideCore

struct ExampleView: View {
  let original: Example
  let evidence: Evidence?
  /// Songs only ever play their own melody. Loops can have one written by this app.
  let canWriteMelody: Bool
  @Environment(Player.self) private var player
  @State private var problem: String?
  @State private var showsMelody: Bool
  /// One switch for every example, so it stays on while browsing songs.
  @AppStorage("showsDrums") private var showsDrums = false

  init(example: Example, evidence: Evidence? = nil, canWriteMelody: Bool = true) {
    original = example
    self.evidence = evidence
    self.canWriteMelody = canWriteMelody
    _showsMelody = State(initialValue: example.hasMelody)
  }

  private var example: Example {
    let tune = canToggleMelody ? original.melody(showsMelody) : original
    return canAddDrums && showsDrums ? tune.addingDrums() : tune
  }
  private var canToggleMelody: Bool {
    !original.chords.isEmpty && (original.hasMelody || canWriteMelody)
  }
  private var canAddDrums: Bool { !original.chords.isEmpty && !original.hasDrums }
  private var isPlaying: Bool { player.playingID == example.id }

  var body: some View {
    @Bindable var player = player
    Panel {
      HStack(alignment: .top) {
        VStack(alignment: .leading, spacing: 4) {
          Text(example.title).font(.headline)
          if !example.caption.isEmpty { Text(example.caption).foregroundStyle(Theme.quiet) }
          if let evidence { EvidenceLabel(evidence: evidence) }
        }
        Spacer()
        Text("\(Int(example.tempo)) BPM").foregroundStyle(Theme.quiet).monospacedDigit()
      }
      PianoRoll(example: example, startedAt: isPlaying ? player.startedAt : nil)
      HStack(spacing: 14) {
        Button {
          player.toggle(example)
        } label: {
          Label(isPlaying ? "Stop" : "Play", systemImage: isPlaying ? "stop.fill" : "play.fill")
            .frame(width: 70)
        }
        .buttonStyle(.borderedProminent)
        Toggle("Loop", isOn: $player.isLooping).toggleStyle(.checkbox).disabled(isPlaying)
        if canToggleMelody {
          Toggle("Melody", isOn: $showsMelody).toggleStyle(.checkbox)
            .help(
              original.hasMelody ? "Turn the melody on or off" : "Add a melody written by this app"
            )
            .onChange(of: showsMelody) { if isPlaying { player.restart(example) } }
        }
        if canAddDrums {
          Toggle("Drums", isOn: $showsDrums).toggleStyle(.checkbox)
            .help("Add a simple beat written by this app")
            .onChange(of: showsDrums) { if isPlaying { player.restart(example) } }
        }
        Spacer()
        SaveMIDIButton(title: "Save MIDI…", example: example, problem: $problem)
      }
      if canAddDrums && showsDrums && !canWriteMelody {
        Text("The drums are a simple beat by this app, not the song's own.")
          .font(.caption).foregroundStyle(Theme.quiet)
      }
      if let message = problem ?? player.problem {
        Text(message).foregroundStyle(Theme.warning)
      }
    }
  }
}

struct SaveMIDIButton: View {
  let title: String
  let example: Example
  @Binding var problem: String?

  var body: some View {
    Button(title, systemImage: "square.and.arrow.down", action: save)
      .help("Save a MIDI file with one track per part, ready to drag into Live")
  }

  private func save() {
    let panel = NSSavePanel()
    panel.allowedContentTypes = [.midi]
    panel.nameFieldStringValue = "Vocaguide \(example.id).mid"
    guard panel.runModal() == .OK, let url = panel.url else { return }
    do {
      try midiFile(for: example).write(to: url)
      problem = nil
      NSWorkspace.shared.activateFileViewerSelecting([url])
    } catch {
      problem = "The MIDI file could not be saved. \(error.localizedDescription)"
    }
  }
}
