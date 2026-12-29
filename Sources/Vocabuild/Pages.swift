import SwiftUI
import VocabuildCore

struct TodayView: View {
  let open: (String) -> Void
  @Environment(ProgressStore.self) private var store

  private var favourite: Trait? {
    traits.filter { store.progress.traitRatings[$0.id, default: 0] >= 4 }
      .max {
        store.progress.traitRatings[$0.id, default: 0]
          < store.progress.traitRatings[$1.id, default: 0]
      }
  }

  var body: some View {
    Page(title: "Today", subtitle: "One small idea at a time.") {
      if let next = store.progress.nextLesson(in: allLessons) {
        nextLesson(next)
      } else {
        Panel {
          Text("Every lesson is done").font(.title2.bold())
          Text("The chords and loops are still here when you want them.")
        }
      }
      TrackView()
      if let favourite, let target = lesson(favourite.lessonID) {
        Panel {
          Text("You love: \(favourite.title.lowercased())").font(.headline)
          Text("When you want a detour, this lesson is about exactly that.")
            .foregroundStyle(Theme.quiet)
          Button(target.title) { open("lesson:\(target.id)") }
        }
      } else {
        Panel {
          Text("What do you love about these songs?").font(.headline)
          Text(
            "Rate six things the artists share, and this page will point you to a matching lesson."
          )
          .foregroundStyle(Theme.quiet)
          Button("Rate them") { open("artists") }
        }
      }
    }
  }

  private func nextLesson(_ next: Lesson) -> some View {
    Panel {
      Text(next.title).font(.title.bold())
      Text(next.idea).font(.title3).lineSpacing(4)
      Button(store.progress.finishedLessons.isEmpty ? "Start here" : "Continue") {
        open("lesson:\(next.id)")
      }
      .buttonStyle(.borderedProminent)
      .controlSize(.large)
    }
  }
}

struct RoadmapView: View {
  let open: (String) -> Void
  @Environment(ProgressStore.self) private var store

  var body: some View {
    Page(title: "Roadmap", subtitle: "\(allLessons.count) short lessons, one idea each.") {
      ForEach(curriculum) { stage in
        VStack(alignment: .leading, spacing: 10) {
          HStack(alignment: .firstTextBaseline, spacing: 10) {
            Text("\(stage.id)").foregroundStyle(Theme.accent)
            Text(stage.title)
            Spacer()
            StageMeter(stage: stage)
          }
          .font(.title2.bold())
          Text(stage.outcome).foregroundStyle(Theme.quiet)
          VStack(spacing: 0) {
            ForEach(stage.lessons) { lesson in
              row(lesson)
              if lesson.id != stage.lessons.last?.id { Divider().overlay(Theme.line) }
            }
          }
          .background(Theme.panel, in: RoundedRectangle(cornerRadius: 10))
        }
      }
    }
  }

  private func row(_ lesson: Lesson) -> some View {
    let done = store.progress.isDone(lesson)
    return Button {
      open("lesson:\(lesson.id)")
    } label: {
      HStack(spacing: 12) {
        Image(systemName: done ? "checkmark.circle.fill" : "circle")
          .foregroundStyle(done ? Theme.accent : Theme.quiet)
          .accessibilityLabel(done ? "Done" : "Not done")
        Text(lesson.title).fontWeight(.medium)
        Spacer()
        Image(systemName: "chevron.right").foregroundStyle(Theme.quiet).accessibilityHidden(true)
      }
      .padding(.horizontal, 16)
      .padding(.vertical, 11)
      .contentShape(Rectangle())
    }
    .buttonStyle(SoftPress())
  }
}

private struct StageMeter: View {
  let stage: Stage
  @Environment(ProgressStore.self) private var store

  var body: some View {
    let done = stage.lessons.filter(store.progress.isDone).count
    HStack(spacing: 4) {
      ForEach(stage.lessons.indices, id: \.self) { index in
        Capsule().fill(index < done ? Theme.accent : Theme.line).frame(width: 12, height: 4)
      }
    }
    .accessibilityElement()
    .accessibilityLabel("\(done) of \(stage.lessons.count) done")
  }
}

struct ArtistsView: View {
  let open: (String) -> Void
  @Environment(ProgressStore.self) private var store

  var body: some View {
    Page(title: "Artists", subtitle: "What connects them, and which part of it is yours.") {
      VStack(alignment: .leading, spacing: 10) {
        Text("Why you might love all three").font(.title2.bold())
        Text("These are guesses about your taste. Rate how much each one matters to you.")
          .foregroundStyle(Theme.quiet)
        ForEach(traits) { trait in traitRow(trait) }
      }
      ForEach(artists) { artist in artistSection(artist) }
    }
  }

  private func traitRow(_ trait: Trait) -> some View {
    Panel {
      Text(trait.title).font(.headline)
      Text(trait.text)
      EvidenceLabel(evidence: trait.evidence)
      HStack {
        Rating(
          title: trait.title, value: store.progress.traitRatings[trait.id, default: 0]
        ) { value in store.change { $0.traitRatings[trait.id] = value } }
        Spacer()
        Button("Go to the lesson") { open("lesson:\(trait.lessonID)") }
      }
    }
  }

  private func artistSection(_ artist: Artist) -> some View {
    VStack(alignment: .leading, spacing: 12) {
      HStack(alignment: .firstTextBaseline, spacing: 10) {
        Text(artist.name).font(.title.bold())
        Text(artist.reading).foregroundStyle(Theme.quiet)
      }
      Text(artist.summary).font(.title3)
      Panel {
        ForEach(Array(artist.facts.enumerated()), id: \.offset) { _, fact in
          VStack(alignment: .leading, spacing: 3) {
            Text(fact.text)
            EvidenceLabel(evidence: fact.evidence)
          }
        }
      }
      Text("Learn from \(artist.name)").font(.headline)
      ForEach(artist.studyLessonIDs.compactMap(lesson)) { lesson in
        Button(lesson.title) { open("lesson:\(lesson.id)") }
          .buttonStyle(.link)
          .foregroundStyle(Theme.accent)
      }
      Text("Listen and read").font(.headline)
      SourceLinks(sources: artist.sources)
    }
    .padding(.top, 14)
  }
}

private struct Rating: View {
  let title: String
  let value: Int
  let choose: (Int) -> Void

  var body: some View {
    HStack(spacing: 6) {
      ForEach(1...5, id: \.self) { number in
        Button {
          choose(number)
        } label: {
          Image(systemName: number <= value ? "circle.fill" : "circle")
            .foregroundStyle(number <= value ? Theme.accent : Theme.quiet)
            .padding(4)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Rate \(title) \(number) out of 5")
        .accessibilityAddTraits(number == value ? .isSelected : [])
      }
    }
  }
}

struct ChordsView: View {
  @Environment(Player.self) private var player
  @AppStorage("loopMood") private var mood = Mood.nihoshika
  @AppStorage("chordSong") private var songID = "heya"
  @State private var problem: String?

  var body: some View {
    Page(
      title: "Chords", subtitle: "The palette for C minor and E♭ major. Click one to hear it."
    ) {
      LazyVGrid(columns: [GridItem(.adaptive(minimum: 210), spacing: 12)], spacing: 12) {
        ForEach(Chords.palette) { chord in chordButton(chord) }
      }
      Text(
        "Note names follow Live, where middle C is C3. Other programs may call the same note C4."
      )
      .foregroundStyle(Theme.quiet)
      nihoshikaSection
      Text("\(loops.count) loops to steal from").font(.title2.bold())
      Picker("Mood", selection: $mood) {
        ForEach(Mood.allCases) { Text($0.rawValue).tag($0) }
      }
      .pickerStyle(.segmented)
      .labelsHidden()
      .onChange(of: mood) { player.stop() }
      LazyVStack(spacing: 14) {
        ForEach(loops.filter { $0.mood == mood }) {
          ExampleView(example: $0.example, evidence: $0.evidence)
        }
      }
    }
  }

  private var nihoshikaSection: some View {
    VStack(alignment: .leading, spacing: 14) {
      Text("にほしか\u{2019}s chords").font(.title2.bold())
      Picker("Song", selection: $songID) {
        ForEach(nihoshikaChords) { Text($0.title).tag($0.id) }
      }
      .pickerStyle(.segmented)
      .labelsHidden()
      .onChange(of: songID) { player.stop() }
      if let song = nihoshikaChords.first(where: { $0.id == songID }) {
        HStack {
          VStack(alignment: .leading, spacing: 4) {
            Text(song.note).foregroundStyle(Theme.quiet)
            EvidenceLabel(evidence: .file)
          }
          Spacer()
          SaveMIDIButton(
            title: "Save all \(song.chords.count) as MIDI…", example: song.example,
            problem: $problem)
        }
        if let problem { Text(problem).foregroundStyle(Theme.warning) }
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 210), spacing: 12)], spacing: 12) {
          ForEach(song.chords) { chord in chordButton(chord) }
        }
      }
    }
  }

  private func chordButton(_ chord: Chord) -> some View {
    let example = Examples.chord(chord)
    let isPlaying = player.playingID == example.id
    return Button {
      player.toggle(example)
    } label: {
      VStack(alignment: .leading, spacing: 6) {
        Text(chord.name).font(.title2.bold())
        Text(chord.feeling)
        Text(chord.keys.map(liveNoteName).joined(separator: " ")).foregroundStyle(Theme.quiet)
        Text("Bass \(liveNoteName(chord.bass))").foregroundStyle(Theme.quiet)
      }
      .frame(maxWidth: .infinity, minHeight: 104, alignment: .topLeading)
      .padding(14)
      .background(Theme.panel, in: RoundedRectangle(cornerRadius: 10))
      .overlay {
        RoundedRectangle(cornerRadius: 10).stroke(Theme.accent, lineWidth: isPlaying ? 2 : 0)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(SoftPress())
  }
}
