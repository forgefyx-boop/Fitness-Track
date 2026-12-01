import SwiftUI

@main
struct FitnessTrackApp: App {
    @StateObject private var store = WorkoutStore()
    var body: some Scene {
        WindowGroup { ContentView().environmentObject(store) }
    }
}