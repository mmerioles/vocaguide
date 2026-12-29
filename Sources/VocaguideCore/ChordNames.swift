func timed(_ loop: String) -> [Chord] {
  loop.split(separator: " ").map { item in
    let halves = item.split(separator: ":")
    guard halves.count == 2, let beats = Double(halves[1]) else {
      preconditionFailure("Bad loop item \(item)")
    }
    return voiced(String(halves[0]), beats: beats)
  }
}

private let roots = [
  "C": 0, "D♭": 1, "D": 2, "E♭": 3, "E": 4, "F": 5, "F♯": 6, "G": 7, "A♭": 8, "A": 9, "B♭": 10,
  "B": 11,
]
private let tones: [String: [Int]] = [
  "": [0, 4, 7], "m": [0, 3, 7], "6": [0, 4, 7, 9], "m6": [0, 3, 7, 9], "add9": [0, 2, 4, 7],
  "m7": [0, 3, 7, 10], "m9": [2, 3, 7, 10], "m11": [3, 5, 7, 10], "maj7": [0, 4, 7, 11],
  "maj9": [2, 4, 7, 11],
  "7": [0, 4, 7, 10], "9": [2, 4, 7, 10], "7(♭9)": [1, 4, 7, 10], "7(♭13)": [0, 4, 8, 10],
  "7(♯9)": [3, 4, 7, 10], "7(♯5)": [0, 4, 8, 10], "aug": [0, 4, 8],
  "7(♯9♭13)": [3, 4, 8, 10], "9sus4": [2, 5, 7, 10], "dim7": [0, 3, 6, 9], "m7♭5": [0, 3, 6, 10],
]

/// Turns a chord name into playable notes: the bass low, the rest near middle C.
func voiced(_ name: String, beats: Double = 4) -> Chord {
  let halves = name.split(separator: "/")
  let rootLength = halves[0].dropFirst().first.map { "♭♯".contains($0) } == true ? 2 : 1
  let quality = String(halves[0].dropFirst(rootLength))
  guard let root = roots[String(halves[0].prefix(rootLength))], let steps = tones[quality],
    let bass = halves.count > 1 ? roots[String(halves[1])] : root
  else {
    preconditionFailure("Unknown chord \(name)")
  }
  let keys = steps.map { 56 + (root + $0 + 4) % 12 }.sorted()
  return Chord(name, bass: 36 + bass, keys: keys, beats: beats)
}
