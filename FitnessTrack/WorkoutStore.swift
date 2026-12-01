import Foundation

struct WorkoutLog: Identifiable, Codable {
    var id = UUID()
    var exercise: String
    var date: Date
    var weightKG: Double
    var sets: Int
    var reps: Int
    var form: String
    var notes: String
}

@MainActor
final class WorkoutStore: ObservableObject {
    @Published var logs: [WorkoutLog] = [] { didSet { save() } }
    private let fileName = "workout-logs.json"

    init() { load() }

    private var fileURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)
    }

    private func load() {
        guard let data = try? Data(contentsOf: fileURL),
              let saved = try? JSONDecoder().decode([WorkoutLog].self, from: data) else { return }
        logs = saved
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(logs) else { return }
        try? data.write(to: fileURL, options: .atomic)
    }

    func add(_ log: WorkoutLog) { logs.insert(log, at: 0) }
}

struct Exercise: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
}

struct TrainingDay: Identifiable {
    let id = UUID()
    let day: String
    let focus: String
    let exercises: [Exercise]
}

let trainingPlan: [TrainingDay] = [
    TrainingDay(day: "Monday", focus: "Upper body", exercises: [
        Exercise(name: "Bench press", detail: "Keep your feet planted and lower the bar with control."),
        Exercise(name: "Seated row", detail: "Pull toward your lower ribs. Keep your back steady."),
        Exercise(name: "Shoulder press", detail: "Brace your core and avoid arching your lower back.")
    ]),
    TrainingDay(day: "Tuesday", focus: "Lower body", exercises: [
        Exercise(name: "Squat", detail: "Keep your whole foot on the floor and knees in line with toes."),
        Exercise(name: "Romanian deadlift", detail: "Push hips back and keep the weight close to your legs."),
        Exercise(name: "Calf raise", detail: "Pause briefly at the top and lower slowly.")
    ]),
    TrainingDay(day: "Wednesday", focus: "Recovery", exercises: [
        Exercise(name: "Easy walk", detail: "Walk at a pace that lets you speak comfortably."),
        Exercise(name: "Mobility", detail: "Move gently through a comfortable range of motion.")
    ]),
    TrainingDay(day: "Thursday", focus: "Upper body", exercises: [
        Exercise(name: "Lat pulldown", detail: "Pull the bar toward your upper chest without swinging."),
        Exercise(name: "Incline dumbbell press", detail: "Lower slowly and keep wrists stacked over elbows."),
        Exercise(name: "Biceps curl", detail: "Keep elbows near your sides.")
    ]),
    TrainingDay(day: "Friday", focus: "Lower body", exercises: [
        Exercise(name: "Leg press", detail: "Keep your lower back against the pad."),
        Exercise(name: "Leg curl", detail: "Use a smooth motion and avoid jerking the weight."),
        Exercise(name: "Lunge", detail: "Take a stable step and keep your front knee controlled.")
    ]),
    TrainingDay(day: "Saturday", focus: "Conditioning", exercises: [
        Exercise(name: "Cycling", detail: "Choose a steady pace you can maintain."),
        Exercise(name: "Plank", detail: "Keep your body in a straight line and breathe normally.")
    ]),
    TrainingDay(day: "Sunday", focus: "Rest", exercises: [
        Exercise(name: "Rest day", detail: "Recover, eat well, and prepare for the next week.")
    ])
]