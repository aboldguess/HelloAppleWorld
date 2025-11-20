// File: HelloAppleWorldApp.swift
// Purpose: Mini README - Application entry point for the HelloAppleWorld iOS app.
// Structure: Defines the @main App struct configuring the primary scene and view hierarchy.
// Notes: Uses SwiftUI lifecycle; prints debug log on launch for easy diagnostics.
import SwiftUI

@main
struct HelloAppleWorldApp: App {
    // Scene definition for the app's window
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onAppear {
                    // Debug logging to help trace app launch within Xcode's console
                    print("[HelloAppleWorld] App launched and ContentView appeared.")
                }
        }
    }
}
