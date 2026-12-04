import SwiftUI

@main
struct MemoryLaneApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .ignoresSafeArea()
                .background(Color(red: 0.953, green: 0.961, blue: 0.937))
        }
    }
}
