import SwiftUI

private let ink = Color(red: 0.13, green: 0.17, blue: 0.16)
private let paper = Color(red: 0.96, green: 0.95, blue: 0.91)
private let accent = Color(red: 0.78, green: 0.31, blue: 0.18)

struct ContentView: View {
    @EnvironmentObject private var store: WorkoutStore
    @State private var selectedExercise: Exercise?
    var body: some View {
        TabView {
            NavigationStack {
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("YOUR TRAINING").font(.caption.weight(.bold)).tracking(2).foregroundStyle(accent)
                            Text("The weekly plan").font(.system(size: 34, weight: .bold, design: .serif)).foregroundStyle(ink)
                            Text("Choose an exercise to read the guide and record a session.")
                                .font(.subheadline).foregroundStyle(.secondary)
                        }
                        ForEach(trainingPlan) { day in
                            VStack(alignment: .leading, spacing: 12) {
                                HStack(alignment: .firstTextBaseline) {
                                    Text(day.day.uppercased()).font(.caption.weight(.bold)).tracking(1.5).foregroundStyle(accent)
                                    Spacer()
                                    Text(day.focus).font(.subheadline).foregroundStyle(.secondary)
                                }
                                ForEach(day.exercises) { exercise in
                                    Button { selectedExercise = exercise } label: {
                                        HStack {
                                            Text(exercise.name).font(.system(size: 18, weight: .semibold, design: .serif)).foregroundStyle(ink)
                                            Spacer()
                                            Image(systemName: "arrow.up.right").foregroundStyle(accent)
                                        }.padding(.vertical, 13)
                                        .overlay(alignment: .bottom) { Rectangle().fill(ink.opacity(0.12)).frame(height: 1) }
                                    }.buttonStyle(.plain)
                                }
                            }
                        }
                    }.padding(22)
                }
                .background(paper.ignoresSafeArea())
                .navigationBarTitleDisplayMode(.inline)
                .sheet(item: $selectedExercise) { exercise in LogExerciseView(exercise: exercise) }
            }.tabItem { Label("Plan", systemImage: "calendar") }

            NavigationStack {
                List {
                    if store.logs.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Image(systemName: "dumbbell").font(.title2).foregroundStyle(accent)
                            Text("No sessions yet").font(.headline)
                            Text("Your saved workout entries will appear here.")
                                .font(.subheadline).foregroundStyle(.secondary)
                        }.padding(.vertical, 12)
                    } else {
                        ForEach(store.logs) { log in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(log.exercise).font(.headline)
                                Text(log.date.formatted(date: .abbreviated, time: .shortened)).font(.caption).foregroundStyle(.secondary)
                                Text("\(log.weightKG, specifier: "%.1f") kg · \(log.sets) sets · \(log.reps) reps · Form: \(log.form)")
                                    .font(.subheadline)
                                if !log.notes.isEmpty { Text(log.notes).font(.subheadline).foregroundStyle(.secondary) }
                            }.padding(.vertical, 5)
                        }.onDelete { store.logs.remove(atOffsets: $0) }
                    }
                }.scrollContentBackground(.hidden).background(paper)
                    .navigationTitle("Training history")
            }.tabItem { Label("History", systemImage: "list.bullet.rectangle") }
        }.tint(accent)
    }
}

struct LogExerciseView: View {
    @EnvironmentObject private var store: WorkoutStore
    @Environment(\.presentationMode) private var presentationMode
    let exercise: Exercise
    @State private var weight = ""
    @State private var sets = "3"
    @State private var reps = "10"
    @State private var form = "Good"
    @State private var notes = ""

    var body: some View {
        NavigationStack {
            Form {
                Section(exercise.name) { Text(exercise.detail).font(.subheadline) }
                Section("Session details") {
                    TextField("Weight (kg)", text: $weight).keyboardType(.decimalPad)
                    TextField("Sets", text: $sets).keyboardType(.numberPad)
                    TextField("Reps", text: $reps).keyboardType(.numberPad)
                    Picker("Form", selection: $form) {
                        Text("Good").tag("Good")
                        Text("Medium").tag("Medium")
                        Text("Bad").tag("Bad")
                    }
                }
                Section("Next session") {
                    TextField("Notes to remember", text: $notes, axis: .vertical).lineLimit(3...6)
                }
            }
            .navigationTitle("Log workout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { presentationMode.wrappedValue.dismiss() } }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }.disabled(Double(weight) == nil || Int(sets) == nil || Int(reps) == nil)
                }
            }
        }
    }

    private func save() {
        guard let w = Double(weight), let s = Int(sets), let r = Int(reps), w >= 0, s > 0, r > 0 else { return }
        store.add(WorkoutLog(exercise: exercise.name, date: Date(), weightKG: w, sets: s, reps: r, form: form, notes: notes))
        presentationMode.wrappedValue.dismiss()
    }
}