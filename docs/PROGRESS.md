# Progress

Mark something done only with proof: a passing test, a clean build, a screenshot.

## Now

- Claude is generating private song parts for SongNotes.swift. Only heya, lyric and rei were available for にほしか. The other 29 songs passed section length and note bounds checks across 88 chart sections only.
- The temporary checker rejects four verified MIDI starts on its 1/12-beat grid. Regenerating from part1.py can undo the corrections. The checked copy is in ~/Library/Application Support/com.mmerioles.vocaguide/review/checked.json.

## Next

- Check notes independently of chord names. Claude’s p6/keys2.py and p7/build.py filter pitches by chart, and p7 can insert an onset at a chord boundary.
- Check alignment before comparing vocal and instrumental editions. Apple lists different durations for 罪悪感と矛盾な自我と共に, 現在心行形, 最近やな夢を見ます, 10,000, アンハッピーバースデイ, 最期で最後 and リリックコンプレックス.

- Compare the remaining にほしか parts as they become available, then recheck the three corrected entries after installation.

- Adjust lessons after the first few are tried in Live and Synthesizer V.

## Open questions

- Which Synthesizer V version and Teto voicebank are in use? The scan found neither on this Mac.
- Which にほしか song and moment matter most? It could shape the examples.
- Are Vocoder, Corpus and Drum Buss available in this copy of Live?

## Done

- Indexed 63 distinct YouTube uploads in docs/NIHOSHIKA.md and verified 31 catalog video references. Fixed the remaining イ存症 link against Apple track 1826222898. The regression test failed before the fix, then 33 tests and lint passed.

- Corrected 147 note events including three omitted bass notes in the private parts and songs.json, keeping study octaves. Compared all 3,210 notes in 11 sections with local MIDI and read back Swift exports within half an export tick. All 32 tests and lint passed.

- Research on the three artists: `docs/RESEARCH.md`.
- App with 51 one-idea lessons in 4 decks, studied in daily sessions with spaced reviews: `make test` passes, `make lint` is clean, a session with a missed card was run in a test copy.
- Study heatmap with streaks and planned reviews on Home, checked by screenshot with made-up data.
- Piano roll with a row for every half step and a name on every note, checked by screenshot.
- Every finished lesson adds a piece to one growing track, with a soft chime that can be turned off.
- Playback: one-shot, loop, switching and fast clicks checked with muted output.
- 45 loops, each with an optional melody.
- Chord catalog of 105 songs, section by section, on a Chords page with one tab per artist and one for general loops: a test checks each chord name against its notes, and a separate script compared the Exact songs with the released MIDI. Not checked by ear.
- MIDI export: all 11 examples open in an independent reader.
