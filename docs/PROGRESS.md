# Progress

Mark something done only with proof: a passing test, a clean build, a screenshot.

## Now

- Nothing in progress.

## Next

- Preserve the preview flag and fractional positions if rebuilding songs.json. The private review/pass2/positions.py file records the mapping for 32 sections.
- Six sections across 現在心行形, 8月3X日 and 7月6日 need original audio for another check. Only cached pitch detections remained for those section comparisons.

- Check chord notes independently of chord names. Songs read from full recordings only keep pitches that fit the chart. The chord hits that were added at chord changes without being heard are now removed.
- Check alignment before comparing vocal and instrumental editions. Apple lists different durations for 罪悪感と矛盾な自我と共に, 現在心行形, 最近やな夢を見ます, 10,000, アンハッピーバースデイ, 最期で最後 and リリックコンプレックス.

- Check the chord hits of the seven にほしか songs whose notes call them less certain: 着包み, アガリ症, 不安, 完璧主義, レイトネス, 怪段 and 最期で最後.

- Read the にほしか melodies again from full songs with vocals. Most now cover only a 30-second preview.

- Adjust lessons after the first few are tried in Live and Synthesizer V.

## Open questions

- Which Synthesizer V version and Teto voicebank are in use? The scan found neither on this Mac.
- Which にほしか song and moment matter most? It could shape the examples.
- Are Vocoder, Corpus and Drum Buss available in this copy of Live?

## Done

- Applied the original blue and mint ribbon V to the README and app. Verified the signed release bundle, all 10 icon sizes, 36 tests and lint.

- Checked 1,719 bass notes across 14 にほしか instrumentals. Lowered 20 estimates in アガリ症 and five in 着包み by an octave after checking harmonics, stereo channels and repeats. Local backups are in review/pass3. Only these pitches changed, all 15,164 exported notes read back, and 36 tests and lint passed.

- Reviewed 35 にほしか songs in docs/NIHOSHIKA.md, checked 34 YouTube references and read back all 15,164 notes in 88 exported sections. The three MIDI entries still match the checked data.
- Corrected preview labels for 32 sections including four mid-bar starts. Verified the installed labels and unchanged music, 36 tests, lint and the release build.

- Indexed 63 distinct YouTube uploads in docs/NIHOSHIKA.md and verified 31 catalog video references. Fixed the remaining イ存症 link against Apple track 1826222898. The regression test failed before the fix, then 33 tests and lint passed.

- Corrected 147 note events including three omitted bass notes in the private parts and songs.json, keeping study octaves. Compared all 3,210 notes in 11 sections with local MIDI and read back Swift exports within half an export tick. All 32 tests and lint passed.

- Research on the three artists: `docs/RESEARCH.md`.
- App with 51 one-idea lessons in 4 decks, studied in daily sessions with spaced reviews: `make test` passes, `make lint` is clean, a session with a missed card was run in a test copy.
- Study heatmap with streaks and planned reviews on Home, checked by screenshot with made-up data.
- Piano roll with a row for every half step and a name on or beside every note. Busy sections scroll sideways and follow playback. The names were checked by screenshot.
- Every finished lesson adds a piece to one growing track, with a soft chime that can be turned off.
- Playback: one-shot, loop, switching and fast clicks checked with muted output.
- 45 loops, each with an optional melody.
- A Drums checkbox, off at first, adds one simple beat by this app to any chord example: tests check that nothing else changes, and a screenshot shows it on a song.
- Real rhythm and bass for 107 of 108 songs and a real melody for 105, kept outside the repository: every song loads in a test, the three corrected MIDI songs are unchanged after installation, and the checks are in `docs/RESEARCH.md`. 囚囚がつかない and 常日頃から have no melody, and 幽艶 has chord names only. 29 of 368 sections have no bass. Not checked by ear.
- Chord catalog of 108 songs, section by section, on a Chords page with one tab per artist and one for general loops: a test checks each chord name against its notes, and a separate script compared the Exact songs with the released MIDI. Not checked by ear.
- MIDI export: all 11 examples open in an independent reader.
