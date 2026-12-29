import Foundation

private let ticksPerBeat = 480

/// Builds a format 1 MIDI file with one track per part, so Live can separate them.
public func midiFile(for example: Example) -> Data {
  let parts = Part.allCases.filter { part in example.notes.contains { $0.part == part } }
  var file = Data("MThd".utf8) + bigEndian(UInt32(6))
  file += bigEndian(UInt16(1)) + bigEndian(UInt16(parts.count + 1))
  file += bigEndian(UInt16(ticksPerBeat))
  file += track(tempoEvents(example.tempo), lengthInTicks: ticks(example.beats))
  for part in parts {
    file += track(
      noteEvents(example.notes.filter { $0.part == part }, name: part.rawValue),
      lengthInTicks: ticks(example.beats))
  }
  return file
}

private struct Event {
  let tick: Int
  let order: Int
  let bytes: [UInt8]
}

private func ticks(_ beats: Double) -> Int { Int((beats * Double(ticksPerBeat)).rounded()) }

private func bigEndian<T: FixedWidthInteger>(_ value: T) -> Data {
  withUnsafeBytes(of: value.bigEndian) { Data($0) }
}

private func tempoEvents(_ tempo: Double) -> [Event] {
  let microseconds = bigEndian(UInt32((60_000_000 / tempo).rounded())).suffix(3)
  return [
    Event(tick: 0, order: 0, bytes: [0xFF, 0x51, 0x03] + microseconds),
    Event(tick: 0, order: 0, bytes: [0xFF, 0x58, 0x04, 4, 2, 24, 8]),
  ]
}

private func noteEvents(_ notes: [Note], name: String) -> [Event] {
  let title = Array(name.utf8)
  return [Event(tick: 0, order: 0, bytes: [0xFF, 0x03, UInt8(title.count)] + title)]
    + notes.flatMap { note in
      [
        Event(
          tick: ticks(note.beat), order: 2, bytes: [0x90, UInt8(note.pitch), UInt8(note.velocity)]),
        // Ends sort before starts, so a repeated note is not cut off by the previous one.
        Event(tick: ticks(note.end), order: 1, bytes: [0x80, UInt8(note.pitch), 0]),
      ]
    }
}

private func track(_ events: [Event], lengthInTicks: Int) -> Data {
  var body = Data()
  var now = 0
  for event in events.sorted(by: { ($0.tick, $0.order) < ($1.tick, $1.order) }) {
    body += variableLength(event.tick - now) + event.bytes
    now = event.tick
  }
  body += variableLength(max(0, lengthInTicks - now)) + [0xFF, 0x2F, 0x00]
  return Data("MTrk".utf8) + bigEndian(UInt32(body.count)) + body
}

func variableLength(_ value: Int) -> [UInt8] {
  var bytes = [UInt8(value & 0x7F)]
  var rest = value >> 7
  while rest > 0 {
    bytes.insert(UInt8(rest & 0x7F) | 0x80, at: 0)
    rest >>= 7
  }
  return bytes
}
