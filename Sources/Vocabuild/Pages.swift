import SwiftUI
import VocabuildCore

struct TodayView: View {
  let open: (String) -> Void
  @Environment(ProgressStore.self) private var store

  private var doneCount: Int { allLessons.filter(store.progress.isDone).count }
  private var favourite: Trait? {
    traits.filter { store.progress.traitRatings[$0.id, default: 0] >= 4 }
      .max {
        store.progress.traitRatings[$0.id, default: 0]
          < store.progress.traitRatings[$1.id, default: 0]
      }
  }

  var body: some View {
    Page(title: "Today", subtitle: "One lesson, one small thing made.") {
      if let next = store.progress.nextLesson(in: allLessons) {
        nextLesson(next)
      } else {
        Panel {
          Text("Every lesson is done").font(.title2.bold())
          Text("Start song four. Your notes and chords are still here when you want them.")
        }
      }
      Panel {
        ProgressView(value: Double(doneCount), total: Double(allLessons.count)) {
          Text("\(doneCount) of \(allLessons.count) lessons done")
        }
      }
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
    HStack(spacing: 24) {
      VStack(alignment: .leading, spacing: 10) {
        Text(next.title).font(.title.bold())
        Text(next.goal).font(.title3)
        Button(store.progress.finishedSteps.isEmpty ? "Start here" : "Continue") {
          open("lesson:\(next.id)")
        }
        .buttonStyle(.borderedProminent)
        .tint(Theme.background)
        .controlSize(.large)
        .padding(.top, 6)
      }
      Spacer()
      HStack(spacing: 14) {
        Drill().frame(width: 40, height: 116).scaleEffect(x: -1).rotationEffect(.degrees(8))
        Drill().frame(width: 40, height: 116).rotationEffect(.degrees(-8))
      }
      .foregroundStyle(Theme.text.opacity(0.9))
      .accessibilityHidden(true)
    }
    .foregroundStyle(.white)
    .padding(26)
    .background(Color(red: 0.70, green: 0.14, blue: 0.25), in: RoundedRectangle(cornerRadius: 14))
  }
}

struct RoadmapView: View {
  let open: (String) -> Void
  @Environment(ProgressStore.self) private var store

  var body: some View {
    Page(title: "Roadmap", subtitle: "Six stages, from listening to three finished songs.") {
      ForEach(curriculum) { stage in
        VStack(alignment: .leading, spacing: 10) {
          HStack(alignment: .firstTextBaseline, spacing: 10) {
            Text("\(stage.id)").foregroundStyle(Theme.red)
            Text(stage.title)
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
          .foregroundStyle(done ? Theme.red : Theme.quiet)
          .accessibilityLabel(done ? "Done" : "Not done")
        VStack(alignment: .leading, spacing: 2) {
          Text(lesson.title).fontWeight(.medium)
          Text(lesson.goal).foregroundStyle(Theme.quiet)
        }
        Spacer()
        Image(systemName: "chevron.right").foregroundStyle(Theme.quiet).accessibilityHidden(true)
      }
      .padding(.horizontal, 16)
      .padding(.vertical, 11)
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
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
          .foregroundStyle(Theme.pink)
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
          Drill()
            .fill(number <= value ? Theme.red : Theme.line)
            .frame(width: 14, height: 26)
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
  @AppStorage("loopMood") private var mood = Mood.artists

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
        RoundedRectangle(cornerRadius: 10).stroke(Theme.red, lineWidth: isPlaying ? 2 : 0)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
  }
}

struct NotesView: View {
  let open: (String) -> Void
  @Environment(ProgressStore.self) private var store

  private var written: [(lesson: Lesson, text: String)] {
    allLessons.compactMap { lesson in
      store.progress.lessonNotes[lesson.id].map { (lesson, $0) }
    }
  }

  var body: some View {
    Page(title: "Notes", subtitle: "Everything you wrote while learning.") {
      if written.isEmpty {
        Panel {
          Text("Nothing here yet. Notes you write in a lesson are collected on this page.")
          Button("Start with listening") { open("lesson:listen") }
        }
      }
      ForEach(written, id: \.lesson.id) { entry in
        Panel {
          Button(entry.lesson.title) { open("lesson:\(entry.lesson.id)") }
            .buttonStyle(.link)
            .foregroundStyle(Theme.pink)
            .font(.headline)
          Text(entry.text).textSelection(.enabled)
        }
      }
    }
  }
}
