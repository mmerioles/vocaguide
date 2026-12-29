# Research

What the lessons are based on. Collected 2026-12-28 in three rounds.

Labels: **said** = the artist stated it. **file** = read from a file the artist released. **measured** = computed from audio.
**listener** = fan or crowd source. **idea** = this project's interpretation.

Nobody listened to the songs to write this. Audio was measured, never heard. Artist files, previews and lyrics are not in this repo.

## What connects them

1. **Direct influence (said).** Jamie Paige calls Haraguchi's work, above all イガク, a massive influence on ROT FOR CLOUT.
   <https://jamiepaige.tumblr.com/post/767067192200167424>
2. **人マニア.** にほしか released a remix (<https://vocadb.net/S/592607>), Jamie Paige a mashup (<https://vocadb.net/S/1030766>).
3. **Minor ninths (file).** Fm9 and Cm9 carry 部屋に照らされた光. Fm9 opens the Machine Love chorus.
4. **The B♭m9 to E♭7 detour (file, measured).** It closes the リリックコンプレックス loop, and appears in the Machine Love chorus at bar 39 with a suspended E♭7.
5. **G–B–E♭ (file).** The augmented triad is inside the altered G7 of 部屋に照らされた光 and the fourth chord of イガク (G–B–E♭–G♭). The function differs: the first resolves to C minor, the second belongs to an E♭ minor-ish loop.
6. **Kasane Teto.** All three have used Teto. Jamie Paige and にほしか use the Synthesizer V voice; Haraguchi's stated Teto method is OpenUtau.

## にほしか (Nihoshika, nihosika)

- DAW: REAPER, listed on <https://piapro.jp/nihosika>. Kurousagi plays guitar on アガリ症 and レイトネス. (said)
- No interview, plugin list, or tuning method was found. Any such setting in the app is a suggestion.
- **部屋に照らされた光**, 110 BPM (file): Fm9, altered G7, Cm9, G7. Swung 16ths. Lead velocity stays at 96. Parts are added about every 8 bars and mostly stay. The lead vocal ends near bar 26 of 44 and the band continues.
- **リリックコンプレックス**, 161 BPM (file): Cm9, E♭7, A♭maj7, B♭m9–E♭7. The melody centres on C while the loop pulls toward A♭. Repeated notes are the commonest melodic move.
- **レイのつぶやき**, 123 BPM (file): C♯m7, F♯m9, C♯/D♯, Dmaj9, with a mainly stepwise 16th-note vocal. A later section runs F♯m9, Bm9, C♯7(♯5), F♯m9, with Em9 as a one-time ending.
- Median length of 40 tracks: 2:10. Jamie Paige: 3:43 (29 tracks). Haraguchi: 2:37 (25). (measured, store listings)
- In 30-second previews, にほしか puts more energy in 250 Hz–2 kHz (42% against 30% and 35%) and less below 90 Hz (25% against 40% and 43%). (measured)
- 部屋に照らされた光 vocal: median glide between notes about 0.07 s over 70 glides. The singer is 可不, not Synthesizer V. (measured)
- Titles pun: いえない is both 言えない and 癒えない; 囚囚がつかない rewrites 収拾がつかない.
- Listeners connect several songs with 界隈曲. The artist was not found saying so. (listener)
- Lyrics often deal with anxiety and self-blame, and a few songs touch on suicidal thoughts.
- Files: MIDI <https://bit.ly/3BJEVmn>, stems <https://bit.ly/3W1ft3h>, リリック MIDI <http://bit.ly/3ZmWUrK>, レイトネス instrumental and drums <https://drive.google.com/drive/folders/1HxspG19eQUHT7yhCUKoVdqtCy8oWDYUd>. The レイのつぶやき readme forbids commercial use and redistribution.

### Chord catalog

Each song in the Chords page has a trust label and a note on its source.

- **Exact:** chord names read from released MIDI. A separate script compared every loop with the files.
- **Clear:** read from released stems, from MIDI with some roots taken from audio, or from two sources that agree.
- **Rough:** one estimate from a full mix or a 30-second official preview.

Method: the bass note is tracked on every half beat, chord tones come from spectral peaks with overtones removed, and two readings are compared. Each song was then corrected by hand against its repeats. Nobody checked the results by ear.

How often the program alone was right on strong beats, against released MIDI by にほしか:

| Input | Root | Chord type |
| --- | --- | --- |
| Separate stems, 2 songs | 88 to 96% | 81 to 95% |
| Full instrumental, 2 songs | 68 to 89% | 61 to 79% |
| 30-second preview, 3 songs | 93%, 77%, 17% | 89%, 60%, 17% |

On five 原口沙輔 songs with released MIDI it got only 40 to 66% of the roots, so their rough songs are doubtful.

Sources:

- Jamie Paige's stems: <https://jamies.page/stems>
- FLAVOR FOLEY's stems, for songs Jamie Paige wrote with Vane Lily and rice: <https://flavorfoley.com/stems>
- 原口沙輔's MIDI and instrumentals: Dropbox folders linked from their official video descriptions
- にほしか's instrumentals: linked from official video descriptions, and <https://piapro.jp>
- アガリ症 chart: <https://music-chord.com/songs/アガリ症-にほしか/>
- イガク and 人マニア charts: <https://www.ufret.jp/song.php?data=158270>, <https://www.ufret.jp/song.php?data=179539>

No audio, MIDI or lyrics from the artists are in this repository.

### Rhythm, bass and melody

The app plays each song's own notes from `songs.json` in its Application Support folder. That file is a private study transcription. It is not in this repository, and without it the app shows plain chords.

- Exact parts come from released MIDI and Synth V projects. The rest are read from stems, or from official instrumentals and 30-second previews.
- にほしか's piapro instrumentals cover nine songs.
- Voice, bass and other instruments are separated with [Demucs](https://github.com/adefossez/demucs). Chords are read with [Basic Pitch](https://github.com/spotify/basic-pitch). Sung notes in the にほしか songs, four 原口沙輔 songs and ten Jamie Paige songs are read with two sizes of [GAME](https://github.com/openvpi/GAME). The other 35 Jamie Paige stem songs were read earlier with a simpler pitch tracker.
- On three にほしか songs with released MIDI, notes found by all four readings were right 92 to 98% of the time, three of four 65 to 82%, and two of four 39 to 52%.
- A separate pitch tracker compared 2,418 melody notes in 26 songs with the separated or released voice: 97.5% had the same note name. This cannot catch errors made by the separation itself.
- In every section of the 32 にほしか songs read from audio, the written harmony fits the recording better than the same notes in any other key. Chord notes outside the named chord were dropped, so a wrong name also gives wrong notes.
- Rhythm was tested by moving each にほしか section's chord hits up to three steps and comparing with the recording. The written place won in 53 of 71 sections. Real MIDI won in 5 of 7, so a loss is a warning, not proof. Six more sections could not be tested because their recordings were no longer at hand. Seven songs say that their hits are less certain.
- In six にほしか songs the vocal and instrumental previews come from different places. Four of them had been read from both together, and were read again from the vocal preview only.
- The 44 Jamie Paige songs outside FLAVOR FOLEY only had checks of format and chord fit after they were read, not a second comparison with the recording.
- Nobody checked these parts by ear.

## 原口沙輔 (Haraguchi Sasuke)

- Ableton Live, mostly stock devices. (said) <https://www.snrec.jp/entry/ex/interview/haraguchi-sasuke_isan>
- Harmony and melody first, then bass, other parts, and drums often last. (said) <https://www.snrec.jp/entry/ex/interview/haraguchi-sasuke_isan_tomita-lab>
- Reverb at minimum size and decay, duplicated in series, as a metal room; a kick through Vocoder modulating itself; a snare built from a kick's attack. (said) <https://www.snrec.jp/entry/ex/interview/haraguchi-sasuke_isan_2>
- The B section breaks the groove, then the chorus lands straight. (said) <https://plugplus.rittor-music.co.jp/learning/interview/kenkai/sasuke3/>
- Miku: melody on a synth, import MIDI, short separated notes, few parameter edits. (said) <https://plugplus.rittor-music.co.jp/hint/article/vocaloid/20th_sasuke/>
- 人マニア gives unrelated samples drum roles and keeps few sounds at once. (critic) <https://plugplus.rittor-music.co.jp/learning/article/kenkai/hitomania/>
- 人マニア MIDI, bars 11 and 12: F♯9sus4, G9/D, Adim7, E♭aug/D, two beats each. (file)
- Released files forbid reposting. Link, never bundle.

## Jamie Paige (she/it)

- Logic Pro, mostly stock. (said) <https://jamiepaige.tumblr.com/post/790990135354408960>
- Starts with one full chorus, then works outward. (said, auto-captions) <https://www.youtube.com/watch?v=S4Q4RSJzu2g>
- **Machine Love**, 175 BPM, E♭ major (file name). Chorus from bass and keyboard stems: Fm9, A♭maj7/B♭, E♭maj9, Cm11. The keys use two shapes over four bass notes. (measured)
- Synthesizer V: wants no automatic pitch, exact lines, instant transitions. (said) <https://bsky.app/profile/jamies.page/post/3li622z7ey22a>
- ROT FOR CLOUT repeats a chorus phrase climbing in quarter tones. (said, file)
- Vocal modes and tension change by section. (file)
- Stems, MIDI and SVP: <https://jamies.page/stems>, CC BY-NC-SA.

## Rejected

- **Keys from 30-second previews.** Usually wrong when checked against Jamie Paige's own labels.
- **"にほしか mixes major and minor thirds."** No more than chance.
- **レイのつぶやき vocal glides.** The audio did not line up with the MIDI.
- **虚無さん** is not by にほしか.
- **Live's device folder as proof of edition.** It lists Suite devices too. Drift, Analog, Simpler, Drum Rack, EQ Eight, Saturator, Overdrive, Reverb, Delay, Chorus-Ensemble, Glue Compressor and Utility are proven by an existing Set.
