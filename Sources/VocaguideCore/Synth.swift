import Foundation

/// Renders an example to mono samples between -1 and 1.
public func render(_ example: Example, sampleRate: Double = 44_100) -> [Float] {
  let secondsPerBeat = 60 / example.tempo
  let tail = 0.6
  let count = Int((example.beats * secondsPerBeat + tail) * sampleRate)
  var mix = [Float](repeating: 0, count: count)
  for note in example.notes {
    let start = Int(note.beat * secondsPerBeat * sampleRate)
    let sound = voice(note, seconds: note.length * secondsPerBeat, sampleRate: sampleRate)
    for (offset, sample) in sound.enumerated() where start + offset < count {
      mix[start + offset] += sample
    }
  }
  let peak = mix.reduce(0) { max($0, abs($1)) }
  guard peak > 0 else { return mix }
  return mix.map { $0 / peak * 0.8 }
}

private func voice(_ note: Note, seconds: Double, sampleRate: Double) -> [Float] {
  let level = Double(note.velocity) / 127
  switch note.part {
  case .drums:
    return drum(note.pitch, sampleRate: sampleRate).map { $0 * Float(level) }
  case .keys:
    return tone(
      note.pitch, seconds: seconds, sampleRate: sampleRate, harmonics: [1, 0.35, 0.12, 0.06],
      decay: 1.6, level: level * 0.16)
  case .bass:
    return tone(
      note.pitch, seconds: seconds, sampleRate: sampleRate, harmonics: [1, 0.5, 0.25, 0.1],
      decay: 0.8, level: level * 0.4)
  case .lead:
    return tone(
      note.pitch, seconds: seconds, sampleRate: sampleRate,
      harmonics: [1, 0, 0.33, 0, 0.2, 0, 0.1],
      decay: 0.2, level: level * 0.3)
  }
}

private func tone(
  _ pitch: Int, seconds: Double, sampleRate: Double, harmonics: [Double], decay: Double,
  level: Double
) -> [Float] {
  let frequency = 440 * pow(2, Double(pitch - 69) / 12)
  let attack = 0.004
  let release = 0.08
  return (0..<Int((seconds + release) * sampleRate)).map { index in
    let time = Double(index) / sampleRate
    let wave = harmonics.enumerated().reduce(0.0) { sum, harmonic in
      sum + harmonic.element * sin(2 * .pi * frequency * Double(harmonic.offset + 1) * time)
    }
    let fadeIn = min(1, time / attack)
    let fadeOut = min(1, max(0, (seconds + release - time) / release))
    return Float(wave * level * fadeIn * fadeOut * exp(-decay * time))
  }
}

private func drum(_ pitch: Int, sampleRate: Double) -> [Float] {
  // A fixed seed keeps every hit, and every test run, identical.
  var seed: UInt32 = 1
  func noise() -> Double {
    seed = seed &* 1_664_525 &+ 1_013_904_223
    return Double(seed) / Double(UInt32.max) * 2 - 1
  }
  let seconds = pitch == DrumPitch.hat ? 0.05 : 0.22
  var previous = 0.0
  return (0..<Int(seconds * sampleRate)).map { index in
    let time = Double(index) / sampleRate
    switch pitch {
    case DrumPitch.kick:
      let phase = 2 * .pi * (48 * time + 110 / 32 * (1 - exp(-32 * time)))
      return Float(sin(phase) * exp(-14 * time) * 0.9)
    case DrumPitch.snare:
      return Float((noise() * 0.5 + sin(2 * .pi * 190 * time) * 0.4) * exp(-20 * time) * 0.6)
    default:
      let current = noise()
      defer { previous = current }
      return Float((current - previous) * exp(-80 * time) * 0.16)
    }
  }
}
