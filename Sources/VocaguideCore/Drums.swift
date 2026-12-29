extension Example {
  public var hasDrums: Bool { notes.contains { $0.part == .drums } }

  /// The same example over a plain beat written by this app. The id stays, so playback can follow.
  /// The hats only play eighths, so the beat fits straight and swung songs alike.
  public func addingDrums() -> Example {
    let bars = Int((beats / 4).rounded(.up))
    let beat =
      drums("x....x..", pitch: DrumPitch.kick, step: 0.5, bars: bars)
      + drums("..x...x.", pitch: DrumPitch.snare, step: 0.5, bars: bars)
      + drums("xxxxxxxx", pitch: DrumPitch.hat, step: 0.5, bars: bars)
    return Example(
      id: id, title: title, caption: caption, tempo: tempo, beats: beats, chords: chords,
      notes: notes + beat.filter { $0.end <= beats })
  }
}
