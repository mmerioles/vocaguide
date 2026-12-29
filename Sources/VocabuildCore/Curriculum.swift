public let curriculum: [Stage] = [
  Stage(
    id: 1, title: "Ears", outcome: "You know what you love and can say why.",
    lessons: [
      Lesson(
        "session", "Set up one song file",
        goal: "Make a single Live Set you will use for every lesson.",
        why:
          "Small pieces that live in one place turn into songs. Scattered experiments rarely do.",
        evidence: .idea,
        steps: [
          Step(.live, "Create a Live Set called Vocabuild Practice. Set the tempo to 110."),
          Step(.live, "Make four MIDI tracks named Keys, Bass, Lead and Drums."),
          Step(.live, "Put Drift on Keys, Bass and Lead. Put a Drum Rack kit on Drums."),
          Step(.live, "Save the MIDI above, drag it into Live, and put each clip on its track."),
        ],
        doneWhen: "Pressing play in Live gives you the loop on your own sounds.",
        examples: ["night"]),
      Lesson(
        "listen", "Listen to three songs, three times",
        goal: "Find the exact moments that get you.",
        why:
          "This app was built by measuring songs, not hearing them. Your ears have to supply the part it cannot.",
        evidence: .idea,
        steps: [
          Step(.ears, "Play all three songs once without doing anything else."),
          Step(.ears, "Play them again. Write down the time of every moment you react to."),
          Step(
            .ears,
            "Third time, name what changed at each moment: chord, rhythm, voice, sound, or silence."
          ),
          Step(.paper, "Finish this sentence in your notes: I love it when a song…"),
        ],
        doneWhen: "You have at least three times written down with a reason next to each.",
        sources: [Links.sad, Links.igaku, Links.machineLove]),
      Lesson(
        "transcribe", "Work out レイトネス by ear",
        goal: "Find the bass notes of eight bars without help.",
        why:
          "No source gives these chords, and measuring them failed. にほしか shared a version without drums, which makes it good ear practice.",
        evidence: .idea,
        steps: [
          Step(.ears, "Download the no-drums version and pick eight bars you like."),
          Step(.live, "Drop it in Live, set the tempo to 151 and loop the eight bars."),
          Step(.live, "On the Bass track, hunt for the lowest note of each bar. Hum it first."),
          Step(.paper, "Write the notes down. Mark the ones you are unsure of."),
        ],
        doneWhen: "Your bass line plays along without sounding wrong for eight bars.",
        sources: [Links.latenessFiles, Links.lateness]),
    ]),
  Stage(
    id: 2, title: "Harmony", outcome: "You can write a loop in C minor and one in E♭ major.",
    lessons: [
      Lesson(
        "ninth", "The chord with a bruise in it",
        goal: "Hear and play Cm9 instead of plain C minor.",
        why:
          "Minor ninths carry both C minor songs にほしか released as MIDI, and one opens the Machine Love chorus. The ninth sits a half step from the third, which gives the chord its ache.",
        evidence: .file,
        steps: [
          Step(.ears, "Play the example. Listen for the rub between D and E♭ in the second chord."),
          Step(.live, "On Keys, play B♭2 D3 E♭3 G3. On Bass, play C2."),
          Step(.live, "Move every note up a fourth to get Fm9. Try both orders."),
          Step(.live, "Remove the C from your Keys part if it is there. The bass already has it."),
        ],
        doneWhen: "You can play Cm9 and Fm9 without looking them up.",
        examples: ["ninth"], sources: [Links.roomMIDI]),
      Lesson(
        "night", "にほしか's minor loop",
        goal: "Build a loop that never settles.",
        why:
          "部屋に照らされた光 circles Fm9, altered G7, Cm9, G7. It starts away from home and leaves home as soon as it arrives.",
        evidence: .file,
        steps: [
          Step(.ears, "Play the example, then the song. Tap when you hear C minor arrive."),
          Step(.live, "Save the MIDI, drag it into Live and replace the rhythm with your own."),
          Step(.live, "Start the loop on Cm9 instead. Notice how much calmer it gets."),
          Step(.live, "Pick the version you prefer and save it as a clip called Night Loop."),
        ],
        doneWhen: "Your loop can repeat for a minute without you wanting to change it.",
        examples: ["night"], sources: [Links.room, Links.roomMIDI]),
      Lesson(
        "augmented", "The three notes they share",
        goal: "Use G–B–E♭ to add one strange moment.",
        why:
          "These three notes are inside にほしか's altered G7 and inside the fourth chord of Haraguchi's イガク. にほしか uses them to fall into C minor. In イガク they sit in a different key.",
        evidence: .file,
        steps: [
          Step(.ears, "Play the example: the three notes, the full chord, then home."),
          Step(.live, "In Night Loop, hold G B E♭ for two extra beats before Cm9."),
          Step(.live, "Try the same three notes going to E♭maj9 instead."),
          Step(.ears, "Play the イガク chord MIDI and find the bar with G, B, E♭ and G♭."),
        ],
        doneWhen: "Your loop has one chord that makes you lean in, and only one.",
        examples: ["augmented"], sources: [Links.igakuFiles, Links.roomMIDI]),
      Lesson(
        "door", "The A♭ door",
        goal: "Step outside the key and come back.",
        why:
          "B♭m9 to E♭7 ends the loop of リリックコンプレックス. The Machine Love chorus takes nearly the same turn. Both point at A♭, which belongs to your key.",
        evidence: .file,
        steps: [
          Step(.ears, "Play the example and listen for D♭ in bars 2 and 4. It is not in C minor."),
          Step(.live, "Write four bars that start on Cm9 and reach A♭maj7 in bar 3."),
          Step(.live, "Use bar 4 for B♭m9 and E♭7. Then loop back to Cm9."),
          Step(.live, "Bring E♭7 in an eighth note early, as the original does."),
        ],
        doneWhen: "You can point to both bars where the colour changes.",
        examples: ["door"], sources: [Links.lyric, Links.lyricMIDI]),
      Lesson(
        "bright", "The same notes, in E♭ major",
        goal: "Turn the key toward the light with only the bass.",
        why:
          "E♭ major and C minor share their notes. The Machine Love chorus holds one keyboard shape while the bass moves from F to B♭, then a second while it moves from E♭ to C.",
        evidence: .measured,
        steps: [
          Step(.ears, "Play the example. The right hand changes only once, in bar 3."),
          Step(.live, "Play the two shapes on Keys and the four bass notes on Bass."),
          Step(.live, "Loop only bars 3 and 4. Decide which one feels like home."),
          Step(.live, "Write your own bass line under the same two shapes."),
        ],
        doneWhen: "You have one loop that lands on E♭ and one that lands on C.",
        examples: ["bright"], sources: [Links.machineLove, Links.jamieStems]),
    ]),
  Stage(
    id: 3, title: "Groove", outcome: "Your loop moves, even with simple drums.",
    lessons: [
      Lesson(
        "swing", "Move the note, not the volume",
        goal: "Make a beat groove by placement alone.",
        why:
          "In 部屋に照らされた光 the lead notes almost all have the same velocity. The feel comes from late offbeat 16ths.",
        evidence: .file,
        steps: [
          Step(.ears, "Compare the straight and swung examples. The volumes are identical."),
          Step(.live, "Program a kick, snare and 16th hats with every velocity equal."),
          Step(.live, "Switch the grid to triplet 16ths and move each offbeat 16th later."),
          Step(.live, "Swing the melody and keys by the same amount."),
        ],
        doneWhen: "You nod along with all velocities still equal.",
        examples: ["straight", "swung"], sources: [Links.room, Links.roomStems]),
      Lesson(
        "dodge", "Let the bass dodge the kick",
        goal: "Get a clear low end by arranging instead of processing.",
        why:
          "Haraguchi built the bass of 「イ三」 from a pitched kick that never lands on the normal kick, and says clearing the low range matters more than effects.",
        evidence: .said,
        steps: [
          Step(.ears, "Play the example and notice that kick and bass take turns."),
          Step(.live, "Write a kick pattern first. Then place bass notes only in the gaps."),
          Step(.live, "Cut lows from Keys and Lead with EQ Eight, starting near 150 Hz."),
          Step(.live, "Put Utility on the Bass and set Width to 0%."),
        ],
        doneWhen: "You can hear every kick and every bass note on small speakers.",
        examples: ["dodge"], sources: [Links.haraguchiTips]),
      Lesson(
        "drumslast", "Write the drums last",
        goal: "Find a beat you would not have programmed first.",
        why:
          "Haraguchi often writes harmony, melody and bass before drums. A finished beat pulls everything else into its grid.",
        evidence: .said,
        steps: [
          Step(.live, "Mute the drums. Loop your keys, bass and any melody."),
          Step(.paper, "Mark the beats that already feel strong."),
          Step(.live, "Add only a kick and one short sound, supporting those beats."),
          Step(.live, "Stop as soon as it moves. Fewer drums is a valid answer."),
        ],
        doneWhen: "Muting the drums hurts, but the loop still works.",
        sources: [Links.haraguchiOrder, Links.thirtyMinutes]),
    ]),
  Stage(
    id: 4, title: "Teto", outcome: "Teto sings your chorus and sounds intended.",
    lessons: [
      Lesson(
        "hook", "Write a hook for a machine",
        goal: "Write a four-bar melody that uses repeated notes.",
        why:
          "In リリックコンプレックス the commonest move in the melody is no move at all: the same note again, in quick 16ths. Small steps come next.",
        evidence: .file,
        steps: [
          Step(.ears, "Play the example. Count how often the pitch stays put."),
          Step(.live, "Over your A♭ door loop, write a rhythm on one note, C4 in Live."),
          Step(.live, "Change a few notes by one step. Start the phrase just before the bar."),
          Step(.live, "Add one bigger leap, and put it on your most important moment."),
        ],
        doneWhen: "You can sing it back an hour later.",
        examples: ["hook"], sources: [Links.lyric, Links.lyricMIDI]),
      Lesson(
        "words", "Hide two meanings in one title",
        goal: "Write a title and eight short lines in Japanese.",
        why:
          "にほしか's titles often say two things. いえない is both 言えない and 癒えない. 囚囚がつかない swaps the kanji in 収拾がつかない.",
        evidence: .file,
        steps: [
          Step(.paper, "List five words for one small, specific feeling."),
          Step(.paper, "For each, look for a homophone or a kanji you can swap."),
          Step(.paper, "Write eight lines. Start three of them the same way."),
          Step(.paper, "Say them out loud. Fix any line where the melody fights the pitch accent."),
        ],
        doneWhen: "Someone who reads Japanese notices the second meaning without being told.",
        sources: [Links.ienai, Links.haraguchiOrder]),
      Lesson(
        "import", "Give the melody to Teto",
        goal: "Move your hook from Live into Synthesizer V.",
        why:
          "Haraguchi writes the melody on a synth, then imports the MIDI. That method was described for Miku in VOCALOID, but the order works here too.",
        evidence: .said,
        steps: [
          Step(.live, "Right-click your hook clip and export it as a MIDI file."),
          Step(.synthV, "Import the MIDI, pick Teto, and match the project tempo to Live."),
          Step(.synthV, "Enter your lyrics in kana, one mora per note."),
          Step(.synthV, "Leave tiny gaps between notes you want to sound crisp."),
          Step(.synthV, "Render to WAV and drop it at the same bar in Live."),
        ],
        doneWhen: "The vocal lines up with your lead synth when both play.",
        examples: ["hook"], sources: [Links.haraguchiMiku]),
      Lesson(
        "tuning", "Tune like a machine on purpose",
        goal: "Hear what instant pitch changes do to a voice.",
        why:
          "The ROT FOR CLOUT vocal file sets note transitions to zero, so Teto jumps between notes. Jamie Paige also asks for no automatic pitch. にほしか has not published a tuning method.",
        evidence: .file,
        steps: [
          Step(.synthV, "Duplicate your vocal so you can compare two versions."),
          Step(.synthV, "On the copy, turn off automatic pitch and set transition times to zero."),
          Step(.synthV, "Add vibrato by hand to two long notes only."),
          Step(.ears, "Compare. Keep the instant version for lines that should bite."),
        ],
        doneWhen: "You chose a transition style per phrase, for a reason.",
        sources: [Links.jamiePitch, Links.jamieStems]),
      Lesson(
        "quarter", "Climb by quarter tones",
        goal: "Make a repeated phrase rise through the cracks.",
        why:
          "ROT FOR CLOUT repeats a chorus phrase that climbs in quarter tones. The file shows notes detuned by exactly 50 cents.",
        evidence: .file,
        steps: [
          Step(.synthV, "Write five short notes on the same pitch."),
          Step(.synthV, "Detune the second by 50 cents. Raise the third by a half step."),
          Step(.synthV, "Continue: a half step plus 50 cents, then a whole step."),
          Step(.live, "Put it right before your chorus and keep the chord still underneath."),
        ],
        doneWhen: "It sounds like rising panic instead of a mistake.",
        sources: [Links.rotForClout, Links.rotNotes]),
      Lesson(
        "sections", "One Teto per section",
        goal: "Change the voice when the song changes.",
        why:
          "In ROT FOR CLOUT, the verse uses Cute at 150 and the pre-chorus uses Mellow at 150 with more breath. Tension stays at 0.74.",
        evidence: .file,
        steps: [
          Step(.synthV, "Split verse, pre-chorus and chorus into separate groups or tracks."),
          Step(
            .synthV, "Give each its own vocal mode. Names and ranges depend on your voicebank."),
          Step(.synthV, "Add a harmony above or below the chorus using notes from the chord."),
          Step(.live, "Turn the harmony down until you miss it only when it is muted."),
        ],
        doneWhen: "You can tell which section is playing from the voice alone.",
        sources: [Links.jamieStems]),
    ]),
  Stage(
    id: 5, title: "Sound", outcome: "You have a small palette that sounds like you.",
    lessons: [
      Lesson(
        "palette", "Choose five sounds",
        goal: "Limit the song to five sounds with different jobs.",
        why:
          "人マニア keeps few sounds playing at once and gives unrelated samples drum roles, according to one producer's analysis. Contrast does the work.",
        evidence: .listener,
        steps: [
          Step(.live, "Pick one each: soft keys, blunt bass, bright pluck, dry drum, odd noise."),
          Step(.live, "Build the pluck in Drift with a short decay and no sustain."),
          Step(.live, "Solo pairs. Replace any two sounds that could be mistaken for each other."),
          Step(.live, "Save the set of tracks as your own template."),
        ],
        doneWhen: "You can name each sound's job in one word.",
        sources: [Links.hitoManiaColumn]),
      Lesson(
        "snare", "Build a snare from a kick",
        goal: "Make a drum nobody else has.",
        why:
          "Haraguchi turned the attack of a kick into a snare with saturation, reverb and heavy transient shaping. The chain below is a shorter version for Live Standard.",
        evidence: .said,
        steps: [
          Step(.live, "Load a kick in Simpler and shorten it until only the click is left."),
          Step(.live, "Add Saturator, then Reverb at about 25% wet with a short decay."),
          Step(
            .live, "Add Drum Buss and raise Transients. Without Drum Buss, use Overdrive."),
          Step(.live, "Cut the lows with EQ Eight and resample the result to a new clip."),
        ],
        doneWhen: "It works as a snare in your loop.",
        sources: [Links.haraguchiTips]),
      Lesson(
        "room", "Make a tiny metal room",
        goal: "Turn a plain sound into a strange space.",
        why:
          "Haraguchi sets Live's Reverb to its smallest values, 0.5 ms predelay, 200 ms decay and 0.22 size, then stacks copies in a row.",
        evidence: .said,
        steps: [
          Step(.live, "Put Reverb on a short piano note and use the three values above."),
          Step(.live, "Duplicate the Reverb two or three times in a row."),
          Step(.live, "Turn your speakers down first, then raise the level at the end."),
          Step(.live, "Use it on one sound only, so the space feels like an object."),
        ],
        doneWhen: "The original piano is hard to recognise.",
        sources: [Links.haraguchiTips]),
      Lesson(
        "chops", "Play a voice like a drum",
        goal: "Turn speech into rhythm.",
        why:
          "Haraguchi chops traditional spoken and sung recordings with Beats warp and pitches them up. Jamie Paige reused vocal chops from an older song in ROT FOR CLOUT.",
        evidence: .said,
        steps: [
          Step(.live, "Record yourself saying one short sentence."),
          Step(.live, "Set the clip to Beats warp and pitch it up five to twelve semitones."),
          Step(.live, "Slice it to a new MIDI track and play the slices like a kit."),
          Step(.live, "Replace two hats or one snare with a slice."),
        ],
        doneWhen: "The voice adds rhythm, even though the words are gone.",
        sources: [Links.haraguchiInterview, Links.rotNotes]),
      Lesson(
        "falling", "Hold the note, drop the floor",
        goal: "Make one melody note mean six different things.",
        why:
          "An analysis of Haraguchi's 『イ三』 describes one melody set over a bass that falls by half steps.",
        evidence: .listener,
        steps: [
          Step(.ears, "Play the example. The top note never changes."),
          Step(.live, "Add one note in the middle of each pair to turn it into a chord."),
          Step(.live, "Put it before a chorus so the bass falls into Cm9 or E♭maj9."),
        ],
        doneWhen: "The held note feels different over each bass note.",
        examples: ["falling"], sources: [Links.haraguchiAnalysis]),
    ]),
  Stage(
    id: 6, title: "Songs", outcome: "Three finished songs, the last one entirely yours.",
    lessons: [
      Lesson(
        "layers", "Add, and rarely remove",
        goal: "Turn a loop into a minute of music.",
        why:
          "In the stems of 部屋に照らされた光, parts join about every eight bars and most of them stay. The vocal ends early and the band plays on.",
        evidence: .measured,
        steps: [
          Step(.ears, "Play the example and name each part as it joins."),
          Step(.live, "Copy your loop across 24 bars and delete almost everything from the start."),
          Step(.live, "Bring in one new part every four or eight bars."),
          Step(.live, "End the vocal before the music ends. Let the band have the last word."),
        ],
        doneWhen: "Every eight bars has something the last eight did not.",
        examples: ["layers"], sources: [Links.roomStems]),
      Lesson(
        "break", "Break the groove, then land",
        goal: "Make the chorus feel bigger without making it louder.",
        why:
          "Haraguchi describes a B section that deliberately upsets the groove, so the chorus lands on a plain, straight beat.",
        evidence: .said,
        steps: [
          Step(.live, "Write four bars before the chorus and take out the steady kick."),
          Step(.live, "Move the accents to unexpected places, or leave one beat empty."),
          Step(.live, "Start the chorus with a kick on every beat."),
        ],
        doneWhen: "The first beat of the chorus feels like landing.",
        sources: [Links.haraguchiGroove]),
      Lesson(
        "mix", "Mix around the voice",
        goal: "Keep every word clear.",
        why:
          "In store previews, にほしか's songs put more of their energy where the voice sits, and less in the sub-bass, than the other two artists.",
        evidence: .measured,
        steps: [
          Step(.live, "Turn everything down. Bring up the vocal first, then drums, then bass."),
          Step(.live, "Add the other parts until the words begin to blur, then back off."),
          Step(.live, "Where Keys and vocal clash, cut Keys a little between 1 and 3 kHz."),
          Step(.ears, "Listen on laptop speakers and earphones. Fix what disappears."),
        ],
        doneWhen: "You can follow the lyrics on laptop speakers.",
        sources: [Links.sad]),
      Lesson(
        "song1", "Song 1: C minor, under 90 seconds",
        goal: "Finish something small.",
        why:
          "Half of the にほしか tracks measured are about 2:10 or shorter, and several are under 90 seconds. A short song is a real song.",
        evidence: .measured,
        steps: [
          Step(.live, "Use Night Loop or the A♭ door. Keep one loop for the whole song."),
          Step(.synthV, "Write one verse and one chorus for Teto."),
          Step(.live, "Arrange it with the layers lesson. Use your five sounds."),
          Step(.live, "Export it, wait a day, and fix no more than three things."),
          Step(.paper, "Give it a title with two meanings."),
        ],
        doneWhen: "There is a WAV file you would play for a friend."),
      Lesson(
        "song2", "Song 2: E♭ major, chorus first",
        goal: "Write from the best part outward.",
        why:
          "Jamie Paige describes finishing one full chorus first, then building the rest of the song around it.",
        evidence: .said,
        steps: [
          Step(.live, "Finish eight bars of chorus, with vocal, drums and every main sound."),
          Step(.live, "Write a verse by removing things from the chorus."),
          Step(.live, "Add the A♭ door once, where it will surprise someone."),
          Step(.synthV, "Give each section its own Teto."),
          Step(.live, "Hide a few notes of the chorus melody in the intro."),
        ],
        doneWhen: "The verse makes you want the chorus.",
        examples: ["bright"], sources: [Links.jamieInterview]),
      Lesson(
        "song3", "Song 3: yours",
        goal: "Break one rule from each artist.",
        why: "The point of learning their habits is to choose which ones to keep.",
        evidence: .idea,
        steps: [
          Step(.paper, "Reread your notes from the first stage. Pick the feeling to aim for."),
          Step(.paper, "Choose one habit from each artist to keep, and one to break."),
          Step(.live, "Move between C minor and E♭ major at least once."),
          Step(.live, "Finish it, then ask one person which moment they remember."),
          Step(.paper, "Publish it, or write down what would make you ready to."),
        ],
        doneWhen: "It sounds like someone who loves those three, and is not any of them.",
        examples: ["door", "bright"]),
    ]),
]

public let allLessons = curriculum.flatMap(\.lessons)
