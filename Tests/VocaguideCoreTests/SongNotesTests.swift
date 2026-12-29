import Foundation
import Testing

@testable import VocaguideCore

private let sample = """
  {"heya": {"tempo": 110, "note": "A test.", "chords": "midi", "bass": "stem", "melody": "project file",
    "sections": [{"name": "Test", "loop": "Fm9:1.5 G7:2.5", "bars": 1, "from": 9,
      "keys": [{"beat": 0, "length": 0.5, "pitches": [56, 60, 63]},
        {"beat": 1.5, "length": 1, "pitches": [59, 62, 65]}],
      "bass": [{"beat": 0, "length": 1, "pitches": [29]}],
      "melody": [{"beat": 0.75, "length": 0.25, "pitches": [72]}]}]}}
  """

@Test func realNotesReplaceTheAppsRhythm() throws {
  let file = FileManager.default.temporaryDirectory.appending(path: "\(UUID()).json")
  try Data(sample.utf8).write(to: file)
  defer { try? FileManager.default.removeItem(at: file) }
  let real = try #require(try loadSongNotes(from: file)["heya"])
  let song = try #require(Artist.nihoshika.songs.first { $0.id == "heya" }).playing(real)
  let section = try #require(song.sections.first)
  #expect(section.beats == 4)
  #expect(section.hasMelody)
  #expect(section.notes.count == 8)
  #expect(section.notes.filter { $0.part == .keys }.map(\.beat) == [0, 0, 0, 1.5, 1.5, 1.5])
  #expect(section.chords.map(\.keys) == [[56, 60, 63], [59, 62, 65]])
  #expect(section.chords[0].bass == 29)
  #expect(section.melody(false).notes.count == 7)
}

@Test func previewPositionsKeepPartialBars() throws {
  let data = sample.replacingOccurrences(
    of: #""from": 9"#, with: #""from": 9.625, "preview": true"#)
  let notes = try JSONDecoder().decode([String: SongNotes].self, from: Data(data.utf8))
  let song = try #require(Artist.nihoshika.songs.first { $0.id == "heya" })
  let real = try #require(notes["heya"])
  let section = try #require(song.playing(real).sections.first)
  #expect(section.caption == "From bar 9, beat \(3.5.formatted()) of the preview.")
}
