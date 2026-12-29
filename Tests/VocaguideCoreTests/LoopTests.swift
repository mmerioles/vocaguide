import Testing

@testable import VocaguideCore

private let allSongs = Artist.allCases.flatMap(\.songs)

private let letters = ["C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11]
private let qualities: [String: Set<Int>] = [
  "": [0, 4, 7], "m": [0, 3, 7], "aug": [0, 4, 8], "6": [0, 4, 7, 9], "add9": [0, 2, 4, 7],
  "m6": [0, 3, 7, 9], "m7": [0, 3, 7, 10], "m9": [0, 2, 3, 7, 10], "m11": [0, 2, 3, 5, 7, 10],
  "maj7": [0, 4, 7, 11], "maj9": [0, 2, 4, 7, 11], "maj7(♯5)": [0, 4, 8, 11],
  "maj7(♯11)": [0, 4, 6, 7, 11], "7": [0, 4, 7, 10], "9": [0, 2, 4, 7, 10],
  "7(♭9)": [0, 1, 4, 7, 10], "7(♯5)": [0, 4, 8, 10], "7(♯9♭13)": [0, 3, 4, 7, 8, 10],
  "7(♯9)": [0, 3, 4, 7, 10], "7(♭13)": [0, 4, 7, 8, 10], "9(♭5)": [0, 2, 4, 6, 10],
  "9(♯11)": [0, 2, 4, 6, 7, 10], "9sus4": [0, 2, 5, 7, 10], "13sus4": [0, 2, 5, 7, 9, 10],
  "dim7": [0, 3, 6, 9], "m7♭5": [0, 3, 6, 10],
]

private func root(_ name: Substring) -> (pitch: Int, rest: Substring)? {
  guard let first = name.first, let letter = letters[String(first)] else { return nil }
  let rest = name.dropFirst()
  if rest.first == "♭" { return ((letter + 11) % 12, rest.dropFirst()) }
  if rest.first == "♯" { return ((letter + 1) % 12, rest.dropFirst()) }
  return (letter, rest)
}

@Test func everyLoopChordIsSpelledTheWayItIsNamed() throws {
  let inLoops = loops.flatMap(\.example.chords)
  let inSongs = allSongs.flatMap { $0.chords + $0.sections.flatMap(\.chords) }
  let inLessons = conceptExamples.flatMap(\.chords)
  for chord in Chords.palette + inLoops + inSongs + inLessons {
    let name = chord.name.replacing(" augmented", with: "aug").replacing(" (open)", with: "")
    let halves = name.split(separator: "/")
    let top = try #require(root(halves[0]))
    let tones = try #require(qualities[String(top.rest)], "Unknown chord \(chord.name)")
    let named = Set(tones.map { ($0 + top.pitch) % 12 })
    let bass = halves.count > 1 ? try #require(root(halves[1])).pitch : top.pitch
    #expect(chord.bass % 12 == bass, "\(chord.name) has the wrong bass")
    let played = Set((chord.keys + [chord.bass]).map { $0 % 12 })
    #expect(played.isSubset(of: named.union([bass])), "\(chord.name) has a note not in its name")
    #expect(played.count >= 3, "\(chord.name) is too thin")
  }
}

@Test func loopsAreUniqueAndFillWholeBars() {
  #expect(Set(loops.map(\.id)).count == loops.count)
  for loop in loops {
    let example = loop.example
    #expect(example.notes.allSatisfy { $0.beat >= 0 && $0.end <= example.beats + 0.001 })
    #expect(example.beats.truncatingRemainder(dividingBy: 4) == 0)
    #expect(example.chords.reduce(0) { $0 + $1.beats }.truncatingRemainder(dividingBy: 4) == 0)
  }
  for mood in Mood.allCases { #expect(loops.contains { $0.mood == mood }) }
}

@Test func songsAreCompleteAndExportOneChordPerBar() {
  #expect(Set(allSongs.map(\.id)).count == allSongs.count)
  #expect(Set(allSongs.flatMap(\.sections).map(\.id)).count == allSongs.flatMap(\.sections).count)
  for song in allSongs {
    #expect(song.url.hasPrefix("https://"), "\(song.title)")
    #expect(!song.chords.isEmpty, "\(song.title)")
    #expect(Set(song.chords.map(\.id)).count == song.chords.count, "\(song.title)")
    #expect(song.example.beats == Double(song.chords.count * 4))
    #expect(song.example.notes.allSatisfy { $0.end <= song.example.beats })
    for section in song.sections {
      #expect(section.chords.reduce(0) { $0 + $1.beats } == section.beats, "\(section.id)")
      #expect(section.notes.allSatisfy { $0.end <= section.beats + 0.001 }, "\(section.id)")
    }
  }
}

@Test func artistLoopsAndGeneralLoopsCoverEverything() {
  let shown = Artist.allCases.flatMap(\.loops) + loops.filter { Mood.general.contains($0.mood) }
  #expect(Set(shown.map(\.id)) == Set(loops.map(\.id)))
}

@Test func isonshouLinksToTheInstrumentalUsedForStudy() throws {
  let song = try #require(Artist.nihoshika.songs.first { $0.title == "イ存症" })
  #expect(song.url == "https://music.apple.com/jp/album/1826222543?i=1826222898")
}
