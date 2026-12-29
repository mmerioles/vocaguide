public let curriculum: [Stage] = [
  Stage(
    id: 1, title: "Building chords", outcome: "You can read a chord name and find its notes.",
    lessons: [
      Lesson(
        "key", "One set of notes, two homes",
        "C minor and E♭ major share the same seven notes: C D E♭ F G A♭ B♭. What changes is which note feels like home. Rest on C and it sounds sad. Rest on E♭ and it sounds bright.",
        examples: ["idea-key"],
        tryIt: Step(.live, "Hold E♭ G B♭ on Keys. Put C under it, then E♭."),
        question: Question(
          "What separates C minor from E♭ major?",
          ["Different notes", "Which note feels like home", "How high you play"], answer: 1,
          because: "The notes are the same. The home note changes the feeling.")),
      Lesson(
        "triad", "Stack every other note",
        "Start on a note of the key and skip every other one. C, skip D, E♭, skip F, G. That is C minor. The three notes are called the root, the 3rd and the 5th.",
        examples: ["idea-triad"],
        tryIt: Step(.live, "Start on A♭ and stack every other note: A♭ C E♭."),
        question: Question(
          "Start on F in C minor and stack. What do you get?", ["F G A♭", "F B♭ C", "F A♭ C"],
          answer: 2,
          because: "Skip G, take A♭. Skip B♭, take C. That is F minor.")),
      Lesson(
        "third", "The 3rd sets the mood",
        "A 3rd that is four half steps above the root sounds major. Three half steps sounds minor. Moving that one note changes the whole feeling.",
        examples: ["idea-third"],
        tryIt: Step(.live, "Play C E G, then lower only the E."),
        question: Question(
          "How do you turn C E G into a minor chord?",
          ["Lower E to E♭", "Lower G to G♭", "Raise C to D♭"], answer: 0,
          because: "The 3rd decides major or minor. E is the 3rd of C.")),
      Lesson(
        "seventh", "Add a 7th",
        "A 7 in a chord name means the note a whole step below the root. For E♭7 that is D♭. A maj7 is only a half step below, so A♭maj7 has G. The 7 pushes forward. The maj7 glows.",
        examples: ["idea-seventh"],
        tryIt: Step(.live, "Play A♭ C E♭ G, then lower the G to G♭."),
        question: Question(
          "What is the 7 in G7?", ["F♯", "E", "F"], answer: 2,
          because: "F is a whole step below G. F♯ would make it Gmaj7.")),
      Lesson(
        "ninth", "The 9th is the 2nd, up high",
        "Count up from C: 1 is C, 2 is D. Keep going and 9 is D again, an octave higher. In Cm9, D rubs against E♭. That rub is the ache.",
        examples: ["ninth"],
        heard: Heard(
          .file, "Both C minor songs にほしか released as MIDI lean on minor ninths.", Links.roomMIDI,
          Links.lyricMIDI),
        tryIt: Step(.live, "Play B♭2 D3 E♭3 G3 on Keys and C2 on Bass."),
        question: Question(
          "What is the 9 of F?", ["A♭", "G", "E♭"], answer: 1,
          because: "The 9 is one step above the root. One step above F is G.")),
      Lesson(
        "alter", "What ♯9 and ♭13 mean",
        "The number finds a note, counting up the root's major scale. The sign moves it a half step. The 9 of G is A, so ♯9 is A♯, the same key as B♭. The 13 is E, so ♭13 is E♭.",
        examples: ["idea-alter"],
        tryIt: Step(.live, "Play G7, then add B♭ on top, then swap D for E♭."),
        question: Question(
          "The 9 of C is D. What is the ♭9?", ["D♭", "D♯", "B♭"], answer: 0,
          because: "Flat means a half step lower, so D becomes D♭.")),
      Lesson(
        "fifth", "Leave out the 5th",
        "The root names the chord. The 3rd sets the mood. The 7th adds direction. A plain 5th mostly backs up the root, so it is the first note to drop when a chord feels crowded.",
        examples: ["idea-fifth"],
        heard: Heard(
          .file, "にほしか's G chords with E♭ in them leave out D, the 5th.", Links.roomMIDI),
        tryIt: Step(.live, "Play G7(♯9♭13) with D3 added, then without it."),
        question: Question(
          "Which note can you usually drop first?", ["The 3rd", "The 7th", "The 5th"], answer: 2,
          because: "The 3rd and 7th carry the character. The 5th adds the least.")),
      Lesson(
        "slash", "Change the floor",
        "D♭/F means a D♭ chord with F in the bass. The keys stay the same, but a new bass note changes how the chord leans.",
        examples: ["loop-float"],
        heard: Heard(
          .file, "部屋に照らされた光 keeps Cm9 in the keys while the bass moves to G.", Links.roomMIDI),
        tryIt: Step(.live, "Hold Cm9 on Keys. Move the bass from C to G."),
        question: Question(
          "What does A♭/B♭ mean?",
          [
            "A♭ and B♭ chords in turn", "An A♭ chord with B♭ in the bass",
            "A B♭ chord with A♭ on top",
          ], answer: 1,
          because: "The chord comes first. The bass note comes after the slash.")),
    ]),
  Stage(
    id: 2, title: "Moving chords", outcome: "You can explain why a loop pulls, and write your own.",
    lessons: [
      Lesson(
        "pull", "Home, away, pull",
        "Most loops use three jobs. Cm is home. Fm moves away. G7 pulls back. Once you hear the jobs, you can swap in other chords that do the same one.",
        examples: ["idea-pull"],
        tryIt: Step(.live, "Play Cm9, Fm9, G7. Stop there and feel it hang."),
        question: Question(
          "Which chord most wants to go to Cm?", ["G7", "Fm9", "A♭maj7"], answer: 0,
          because: "G7 is the pull. Stopping on it feels unfinished.")),
      Lesson(
        "borrowed", "The borrowed B",
        "C minor has B♭, which gives you a soft Gm7. Raise B♭ to B and it becomes G7. That B sits a half step under C and wants to rise into it.",
        examples: ["idea-borrowed"],
        tryIt: Step(.live, "Play Gm7 to Cm9, then G7 to Cm9. Change only B♭ to B."),
        question: Question(
          "Which note makes G7 pull to C minor?", ["D", "G", "B"], answer: 2,
          because: "B is a half step below C, so it leans upward.")),
      Lesson(
        "augmented", "The tense G",
        "G7(♯9♭13) keeps the B that pulls, then adds E♭ and B♭ from C minor. It is tense, but it still sounds like your key.",
        examples: ["augmented"],
        heard: Heard(
          .file,
          "にほしか uses this chord. Its G, B and E♭ also sit inside the fourth chord of Haraguchi's イガク.",
          Links.roomMIDI, Links.igakuFiles),
        tryIt: Step(.live, "Swap a plain G7 in a loop for B2 E♭3 F3 B♭3 over G1."),
        question: Question(
          "In G B E♭ F B♭, which note is outside C minor?", ["E♭", "B", "B♭"], answer: 1,
          because: "Only B is borrowed. The rest belong to the key.")),
      Lesson(
        "night", "Start away from home",
        "This loop begins on Fm9, not Cm9. Home arrives in the middle, then G7 pushes you out again. That is why it can repeat without feeling finished.",
        examples: ["night"],
        heard: Heard(.file, "These are the main chords of 部屋に照らされた光.", Links.room, Links.roomMIDI),
        tryIt: Step(.live, "Play the loop starting from Cm9. Hear how much calmer it is."),
        question: Question(
          "Why does this loop feel restless?",
          ["It is very fast", "It never plays Cm9", "It starts and ends away from home"], answer: 2,
          because: "It passes through home without resting there.")),
      Lesson(
        "door", "Pull to any chord",
        "G7 pulls to C. The same trick works anywhere: go up a 5th from your target and play a 7 chord. For A♭, that is E♭7. Its D♭ is outside the key and falls into C.",
        examples: ["door"],
        heard: Heard(
          .file, "E♭7 to A♭maj7 is the turn in the middle of リリックコンプレックス.", Links.lyric,
          Links.lyricMIDI),
        tryIt: Step(.live, "Play E♭7 to A♭maj7. Then try C7 to Fm9."),
        question: Question(
          "Which chord pulls to Fm?", ["C7", "F7", "B♭7"], answer: 0,
          because: "C is a 5th above F. C7 pulls to F the way G7 pulls to C.")),
      Lesson(
        "twofive", "Set up the pull",
        "Put a minor chord a 5th above your 7 chord and the pull gets a runway. For E♭7, that is B♭m9. So B♭m9, E♭7, A♭maj7 falls like three steps down.",
        examples: ["idea-twofive"],
        heard: Heard(
          .file, "B♭m9 to E♭7 closes the リリックコンプレックス loop. There it skips A♭ and lands on Cm9.",
          Links.lyricMIDI),
        tryIt: Step(.live, "Play B♭m9, E♭7, then choose A♭maj7 or Cm9."),
        question: Question(
          "Which bass note sets up G7 this way?", ["A♭", "D", "B♭"], answer: 1,
          because: "D is a 5th above G.")),
      Lesson(
        "drop", "Slide by a half step",
        "Two chords can connect just because their bass notes touch. F♯dim7 is outside the key, but its bass slides one half step down into Fm9, so it sounds planned.",
        examples: ["loop-drop"],
        heard: Heard(.file, "部屋に照らされた光 makes this slide around bars 20 and 24.", Links.roomMIDI),
        tryIt: Step(.live, "Put F♯dim7 before any Fm9 in your loop."),
        question: Question(
          "Why does F♯dim7 to Fm9 sound smooth?",
          ["Both are major", "They share a root", "The bass moves one half step"], answer: 2,
          because: "A half-step slide in the bass glues them together.")),
      Lesson(
        "passing", "Small chords between big ones",
        "A passing chord lasts half a beat or so. It is not a stop, only a step on the way. Here D♭/E♭ and D♭/F walk the bass up to A♭.",
        examples: ["loop-every-step"],
        heard: Heard(.file, "リリックコンプレックス does this each time it reaches A♭.", Links.lyricMIDI),
        tryIt: Step(
          .live, "Before a chord change, add one half-beat chord with a bass note in between."),
        question: Question(
          "What is a passing chord for?",
          ["Joining two bigger chords", "Ending the song", "Replacing the bass line"], answer: 0,
          because: "It fills the gap and makes the arrival feel earned.")),
      Lesson(
        "bright", "One shape, two chords",
        "Hold one shape in the keys and move only the bass. Each bass note turns the same shape into a new chord. It is an easy way to sound rich.",
        examples: ["bright"],
        heard: Heard(
          .measured, "The Machine Love chorus uses two shapes over four bass notes.",
          Links.machineLove, Links.jamieStems),
        tryIt: Step(.live, "Hold B♭2 D3 F3 G3. Play E♭ in the bass, then C."),
        question: Question(
          "You keep the keys and change the bass. What happens?",
          ["Nothing changes", "You get a new chord", "The key must change"], answer: 1,
          because: "We hear a chord from its bass note up.")),
      Lesson(
        "order", "Same chords, new order",
        "You do not need more chords for a new section. Reorder the ones you have, and let one new chord stand out.",
        examples: ["loop-whole-section"],
        heard: Heard(
          .file,
          "Bars 17 to 24 of 部屋に照らされた光 reshuffle the loop's chords and add A♭maj9 and F♯dim7.",
          Links.roomMIDI),
        tryIt: Step(.live, "Take your four chords and start from the third."),
        question: Question(
          "What is the simplest way to get a new section?",
          ["Add ten new chords", "Change the tempo", "Reorder the chords you have"], answer: 2,
          because: "Listeners know the sounds already, so a new order feels fresh and related.")),
    ]),
  Stage(
    id: 3, title: "Groove", outcome: "You can make a loop move with a few hits.",
    lessons: [
      Lesson(
        "grid", "Sixteen slots",
        "One bar has four beats, and each beat splits into four. That gives 16 slots. Beats land on slots 1, 5, 9 and 13. The rest is where groove lives.",
        examples: ["straight"],
        tryIt: Step(.live, "Put a kick on slots 1 and 9, and a snare on 5 and 13."),
        question: Question(
          "Which slot is beat 3?", ["3", "9", "12"], answer: 1,
          because: "Each beat takes four slots, so beat 3 starts on slot 9.")),
      Lesson(
        "swing", "Late, not louder",
        "Swing delays every second 16th a little. Nothing gets louder. Only the timing changes, and the beat starts to bounce.",
        examples: ["straight", "swung"],
        heard: Heard(
          .file, "部屋に照らされた光 swings its 16ths while the lead stays at almost one volume.",
          Links.roomMIDI),
        tryIt: Step(.live, "Delay every second 16th in your hats. Leave the velocities alone."),
        question: Question(
          "What does swing change?", ["The volume", "The tempo", "When the offbeat notes land"],
          answer: 2,
          because: "It moves the in-between notes later.")),
      Lesson(
        "early", "Arrive early",
        "Change chord an eighth note before the bar line and the music leans forward. Your ear expects the change on beat 1, so early feels urgent.",
        examples: ["loop-every-step"],
        heard: Heard(.file, "E♭7 and B♭m9 both come in early in リリックコンプレックス.", Links.lyricMIDI),
        tryIt: Step(.live, "Pull one chord in your loop an eighth note earlier."),
        question: Question(
          "What does an early chord do?",
          ["Pushes the music forward", "Slows the song down", "Changes the key"], answer: 0,
          because: "It lands before you expect it, which adds energy.")),
      Lesson(
        "dodge", "Take turns",
        "Kick and bass share the same low space. If they start together, they blur. Put bass notes in the gaps between kicks and both stay clear.",
        examples: ["dodge"],
        heard: Heard(
          .said, "Haraguchi built the bass of 「イ三」 so that it never lands on the normal kick.",
          Links.haraguchiTips),
        tryIt: Step(.live, "Write a kick first, then place bass notes only in the gaps."),
        question: Question(
          "Kick and bass sound muddy. What do you try first?",
          ["Turn both up", "Move the bass off the kick", "Add reverb"], answer: 1,
          because: "Better timing fixes it before any effect does.")),
      Lesson(
        "drumslast", "Fewer drums",
        "Chords, bass and melody already have strong moments. Drums only need to support those. Written last, they usually end up simpler and fit better.",
        heard: Heard(
          .said, "Haraguchi often writes harmony, melody and bass before the drums.",
          Links.haraguchiOrder, Links.thirtyMinutes),
        tryIt: Step(.live, "Mute your drums. Add back only a kick and one short sound."),
        question: Question(
          "Why write drums last?",
          [
            "Drums are less important", "It saves computer power",
            "They can support what is already there",
          ], answer: 2,
          because: "You can hear where the song needs a push.")),
    ]),
  Stage(
    id: 4, title: "Melody and voice", outcome: "You can write a hook and make Teto sing it.",
    lessons: [
      Lesson(
        "chordtones", "Safe notes and spicy notes",
        "Notes inside the chord sound settled. Notes outside it sound restless and want to step to a neighbour. A good melody uses both.",
        examples: ["hook"],
        tryIt: Step(.live, "Over Fm9, hold A♭. Then hold B♭ and let it fall to A♭."),
        question: Question(
          "Which note sounds most settled over Fm?", ["A♭", "B♭", "B"], answer: 0,
          because: "A♭ is the 3rd of F minor, so it is part of the chord.")),
      Lesson(
        "hook", "Repeat the note",
        "A hook does not need to jump around. Repeating one note in a catchy rhythm is easy to remember, and it suits a synthetic voice. Then one leap stands out.",
        examples: ["hook"],
        heard: Heard(
          .file, "In リリックコンプレックス the commonest melody move is the same note again.", Links.lyric,
          Links.lyricMIDI),
        tryIt: Step(.live, "Write a rhythm on C4. Move only two notes by one step."),
        question: Question(
          "What makes a leap stand out?",
          ["Many other leaps", "Small moves around it", "A faster tempo"], answer: 1,
          because: "Contrast does it. One leap among repeats gets noticed.")),
      Lesson(
        "falling", "New chord, new feeling",
        "The same melody note means something different over each bass note. So you can keep a melody still and let the harmony tell the story.",
        examples: ["falling"],
        heard: Heard(
          .listener,
          "An analysis of 『イ三』 describes one melody over a bass that falls by half steps.",
          Links.haraguchiAnalysis),
        tryIt: Step(.live, "Hold G in the melody and walk the bass down from C."),
        question: Question(
          "The melody stays on G. What can change its feeling?",
          ["Nothing", "Only the volume", "The chord under it"], answer: 2,
          because: "We hear a note against what is below it.")),
      Lesson(
        "words", "Two meanings in one title",
        "Japanese is full of words that sound the same. Swap the kanji and one title says two things at once.",
        heard: Heard(
          .file, "にほしか's いえない can be 言えない (can't say) or 癒えない (won't heal).", Links.ienai),
        tryIt: Step(.ears, "Play いえない and listen for both meanings."),
        question: Question(
          "How does いえない hold two meanings?",
          ["Two words share one sound", "It is slang", "It is sung twice"], answer: 0,
          because: "Written in kana, it does not choose between them.")),
      Lesson(
        "import", "One mora, one note",
        "Japanese lyrics are counted in mora, not syllables. きょう is two: きょ and う. Start with one note for each, then join notes only where you want a smoother line.",
        heard: Heard(
          .said,
          "Haraguchi writes the tune on a synth first, then imports it. That was described for Miku.",
          Links.haraguchiMiku),
        tryIt: Step(.synthV, "Import a short melody as MIDI and type one kana per note."),
        question: Question(
          "How many notes does とうきょう start with?", ["2", "4", "5"], answer: 1,
          because: "と・う・きょ・う is four mora.")),
      Lesson(
        "tuning", "Slide or jump",
        "A person slides between notes. Set that slide to zero and the voice jumps, which sounds like a machine. Neither is wrong. It is a style choice.",
        heard: Heard(
          .file,
          "The ROT FOR CLOUT vocal file has transitions at zero. にほしか has not shared a tuning method.",
          Links.jamiePitch, Links.jamieStems),
        tryIt: Step(.synthV, "Copy a phrase and set the transition times to zero. Compare."),
        question: Question(
          "What makes a voice sound more robotic?",
          ["More breath", "Longer slides", "Instant jumps between notes"], answer: 2,
          because: "Real voices cannot change pitch instantly.")),
      Lesson(
        "quarter", "Between the keys",
        "A half step is 100 cents. Detune a note by 50 cents and it falls between two piano keys. Climb that way and it feels like rising panic.",
        heard: Heard(
          .file, "ROT FOR CLOUT has a chorus phrase that climbs in 50-cent steps.",
          Links.rotForClout, Links.rotNotes),
        tryIt: Step(.synthV, "Repeat one note four times. Raise each by 50 cents more."),
        question: Question(
          "How far is 50 cents?", ["Half of a half step", "A whole step", "An octave"], answer: 0,
          because: "100 cents is one piano key, so 50 is halfway.")),
      Lesson(
        "sections", "A voice for each section",
        "Changing the voice tells people the song has moved on. A bright verse and a soft, breathy pre-chorus feel like two places.",
        heard: Heard(
          .file,
          "ROT FOR CLOUT uses Cute in the verse, then Mellow with more breath in the pre-chorus.",
          Links.jamieStems),
        tryIt: Step(.synthV, "Give your verse and chorus different vocal modes."),
        question: Question(
          "Why change the voice between sections?",
          ["To hide mistakes", "To mark a new part of the song", "To save time"], answer: 1,
          because: "The ear notices a new voice even before new chords.")),
    ]),
  Stage(
    id: 5, title: "Sound", outcome: "You know what each knob is for.",
    lessons: [
      Lesson(
        "envelope", "The shape of a sound",
        "Attack is how fast a sound starts. Decay is how fast it falls. Sustain is the level it holds. A pluck has a fast attack, a short decay and no sustain.",
        tryIt: Step(.live, "In Drift, set sustain to zero and shorten the decay."),
        question: Question(
          "You want a pluck. What do you do with sustain?",
          ["Turn it down", "Turn it up", "Leave it at half"], answer: 0,
          because: "With no sustain, the sound dies away by itself.")),
      Lesson(
        "palette", "Few sounds, big contrast",
        "Five sounds that differ are stronger than twenty that blend. Give each one a job: soft, blunt, bright, dry, odd.",
        heard: Heard(
          .listener, "One producer's analysis says 人マニア keeps only a few sounds playing at once.",
          Links.hitoManiaColumn),
        tryIt: Step(.live, "Solo two sounds. If you could mix them up, replace one."),
        question: Question(
          "What makes a small palette work?",
          ["Expensive plugins", "Each sound is clearly different", "Everything is loud"], answer: 1,
          because: "Contrast lets every sound be heard.")),
      Lesson(
        "snare", "Saturation adds bite",
        "Saturation bends a sound and creates new, higher overtones. A dull hit gets brighter and seems louder. That is how a kick can turn into a snare.",
        heard: Heard(
          .said,
          "Haraguchi made a snare from the attack of a kick with saturation, reverb and transient shaping.",
          Links.haraguchiTips),
        tryIt: Step(.live, "Shorten a kick to its click, then add Saturator."),
        question: Question(
          "What does saturation add?", ["Echoes", "Silence", "New overtones"], answer: 2,
          because: "Those overtones are why it cuts through.")),
      Lesson(
        "room", "Tiny rooms sound like metal",
        "Reverb is thousands of fast echoes. Make the room tiny and they arrive so close together that you hear a metallic tone instead of a space.",
        heard: Heard(
          .said, "Haraguchi uses Live's Reverb at its smallest size and stacks copies in a row.",
          Links.haraguchiTips),
        tryIt: Step(
          .live, "Turn your speakers down. Set Reverb to its smallest size and shortest decay."),
        question: Question(
          "A tiny reverb sounds like what?", ["Something metallic", "A cathedral", "Nothing"],
          answer: 0,
          because: "The echoes are so close that they blend into a tone.")),
      Lesson(
        "chops", "A voice can be a drum",
        "Consonants are short bursts of noise, just like hats and snares. Cut a voice into slices and you can play it as a kit.",
        heard: Heard(
          .said, "Haraguchi chops old spoken and sung recordings and pitches them up.",
          Links.haraguchiInterview),
        tryIt: Step(.live, "Slice a spoken sentence to a new MIDI track and play it."),
        question: Question(
          "Why do voice slices work as drums?",
          ["Voices are always in key", "Consonants are short noise bursts", "They have no pitch"],
          answer: 1,
          because: "A sharp t or k acts like a hat.")),
      Lesson(
        "mix", "Make room for the voice",
        "Two sounds in the same range hide each other. Words live mostly in the middle, so cut the keys a little there instead of turning the vocal up.",
        heard: Heard(
          .measured,
          "In previews, にほしか's songs put more energy in the middle and less in the deep bass than the other two.",
          Links.sad),
        tryIt: Step(.live, "Put EQ Eight on Keys and dip 1 to 3 kHz a little."),
        question: Question(
          "The words are hard to hear. What do you try first?",
          ["Add more reverb", "Turn everything up", "Cut the keys where the voice sits"], answer: 2,
          because: "Clearing space beats adding volume.")),
    ]),
  Stage(
    id: 6, title: "Songs", outcome: "You can turn a loop into a finished song.",
    lessons: [
      Lesson(
        "layers", "Add one thing at a time",
        "A loop becomes a song when something changes. The easiest change is adding one part every eight bars. The chords can stay the same.",
        examples: ["layers"],
        heard: Heard(
          .measured, "In 部屋に照らされた光 parts join about every eight bars, and most stay.",
          Links.roomStems),
        tryIt: Step(.live, "Copy your loop for 24 bars. Start with only the keys."),
        question: Question(
          "How do you keep a repeating loop interesting?",
          ["Add or remove a part", "Repeat it louder", "Never repeat it"], answer: 0,
          because: "One clear change every few bars is enough.")),
      Lesson(
        "break", "Trip, then land",
        "Upset the beat before the chorus: drop the kick, leave a gap, shift an accent. A plain, steady beat then feels huge.",
        heard: Heard(
          .said,
          "Haraguchi describes breaking the groove before the chorus of 人マニア, then landing it straight.",
          Links.haraguchiGroove),
        tryIt: Step(.live, "Remove the kick for the four bars before your chorus."),
        question: Question(
          "How can a chorus feel bigger without more volume?",
          ["Add ten layers", "Unsettle the part before it", "Make it longer"], answer: 1,
          because: "The contrast does the work.")),
      Lesson(
        "chorusfirst", "Start with the best part",
        "Finish the chorus first. The verse is then the chorus with things taken away, so they belong together and the chorus still wins.",
        heard: Heard(
          .said, "Jamie Paige describes finishing one full chorus first, then working outward.",
          Links.jamieInterview),
        tryIt: Step(.live, "Copy your chorus. Remove half the parts and call it a verse."),
        question: Question(
          "What is a quick way to write a verse?",
          ["Use a new key", "Write ten new parts", "Take parts away from the chorus"], answer: 2,
          because: "It leaves the chorus somewhere to grow.")),
      Lesson(
        "short", "Short songs count",
        "You do not need four minutes. One verse and two choruses can be a whole song, and finishing teaches you more than starting again.",
        heard: Heard(
          .measured, "Half of the にほしか tracks measured are about 2:10 or shorter.",
          Links.nihoshikaPage),
        tryIt: Step(.live, "Arrange one loop into 60 seconds with a beginning and an end."),
        question: Question(
          "What is the best goal for a first song?",
          ["Finish a short one", "Make it four minutes", "Make it perfect"], answer: 0,
          because: "Every finished song teaches you the parts a loop cannot.")),
      Lesson(
        "yours", "Keep one, break one",
        "Style is a set of choices. Keep one habit from each artist and break another on purpose. What is left over starts to sound like you.",
        tryIt: Step(.live, "Start with one にほしか loop. Change one chord and the whole rhythm."),
        question: Question(
          "How do you turn influence into your own style?",
          [
            "Copy one song exactly", "Choose what to keep and what to change",
            "Avoid listening to others",
          ], answer: 1,
          because: "Choosing is the style.")),
    ]),
]

public let allLessons = curriculum.flatMap(\.lessons)
