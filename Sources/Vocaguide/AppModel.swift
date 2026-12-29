import AVFoundation
import Observation
import VocaguideCore

@MainActor @Observable
final class ProgressStore {
  private(set) var progress = LessonProgress()
  private(set) var problem: String?
  private let file: URL

  init(file: URL) {
    self.file = file
    do {
      progress = try loadProgress(from: file)
    } catch {
      problem =
        "Your saved progress could not be read, so nothing will be saved until this is fixed. The file is \(file.path). \(error.localizedDescription)"
    }
  }

  func change(_ edit: (inout LessonProgress) -> Void) {
    guard problem == nil else { return }
    var updated = progress
    edit(&updated)
    do {
      try saveProgress(updated, to: file)
      progress = updated
    } catch {
      problem = "Your progress could not be saved. \(error.localizedDescription)"
    }
  }
}

/// The transcribed notes kept on this Mac. Without the file, songs show their chord names only.
@MainActor @Observable
final class SongBook {
  private(set) var notes: [String: SongNotes] = [:]
  private(set) var problem: String?

  init(file: URL) {
    guard FileManager.default.fileExists(atPath: file.path) else {
      problem = "The songs' own notes are not on this Mac, so only plain chords are shown."
      return
    }
    do {
      notes = try loadSongNotes(from: file)
    } catch {
      problem = "The songs' own notes could not be read. \(error.localizedDescription)"
    }
  }
}

@MainActor @Observable
final class Player {
  private(set) var playingID: String?
  private(set) var startedAt: Date?
  private(set) var problem: String?
  var isLooping = true

  private let engine = AVAudioEngine()
  private let node = AVAudioPlayerNode()
  private let chimeNode = AVAudioPlayerNode()
  private var request = 0

  init() {
    engine.attach(node)
    engine.attach(chimeNode)
    chimeNode.volume = 0.3
  }

  /// Plays over silence only, so it never clashes with a loop.
  func ring(_ chime: Example) {
    guard playingID == nil else { return }
    Task {
      let samples = await Task.detached { render(chime) }.value
      guard playingID == nil else { return }
      do {
        try startChime(samples)
      } catch {
        problem = "Sound could not start. \(error.localizedDescription)"
      }
    }
  }

  private func startChime(_ samples: [Float]) throws {
    let buffer = try makeBuffer(samples)
    engine.connect(chimeNode, to: engine.mainMixerNode, format: buffer.format)
    if !engine.isRunning { try engine.start() }
    chimeNode.stop()
    chimeNode.scheduleBuffer(buffer, completionHandler: nil)
    chimeNode.play()
  }

  func toggle(_ example: Example) {
    if playingID == example.id { stop() } else { play(example) }
  }

  /// Starts again from the top after an example's notes change.
  func restart(_ example: Example) {
    play(example)
  }

  func stop() {
    request += 1
    node.stop()
    playingID = nil
    startedAt = nil
  }

  private func play(_ example: Example) {
    stop()
    problem = nil
    playingID = example.id
    let current = request
    let loops = isLooping
    Task {
      let samples = await Task.detached { render(example) }.value
      guard current == request else { return }
      do {
        try start(samples, example: example, loops: loops, request: current)
      } catch {
        stop()
        problem = "Sound could not start. \(error.localizedDescription)"
      }
    }
  }

  private func start(_ samples: [Float], example: Example, loops: Bool, request current: Int)
    throws
  {
    // A loop has to end exactly on the bar, so the fading tail is left out.
    let loopLength = Int(example.beats * 60 / example.tempo * 44_100)
    let audible = loops ? Array(samples.prefix(loopLength)) : samples
    let buffer = try makeBuffer(audible)
    chimeNode.stop()
    engine.connect(node, to: engine.mainMixerNode, format: buffer.format)
    if !engine.isRunning { try engine.start() }
    node.scheduleBuffer(
      buffer, at: nil, options: loops ? .loops : [], completionCallbackType: .dataPlayedBack
    ) { [weak self] _ in
      Task { @MainActor in
        if self?.request == current { self?.stop() }
      }
    }
    node.play()
    startedAt = .now
  }

  private func makeBuffer(_ samples: [Float]) throws -> AVAudioPCMBuffer {
    guard let format = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 1),
      let buffer = AVAudioPCMBuffer(
        pcmFormat: format, frameCapacity: AVAudioFrameCount(samples.count)),
      let channel = buffer.floatChannelData?[0]
    else { throw CocoaError(.featureUnsupported) }
    buffer.frameLength = AVAudioFrameCount(samples.count)
    for (index, sample) in samples.enumerated() { channel[index] = sample }
    return buffer
  }
}
