// File: ContentView.swift
// Purpose: Mini README - Presents the main Hello World interface and interactive guidance.
// Structure: SwiftUI view with hero text, tap interaction, and debug logging for user actions.
// Notes: Designed for clarity, security-conscious defaults, and easy modification by developers.
import SwiftUI

struct ContentView: View {
    @State private var greeting: String = "Hello, Apple World!"
    @State private var showInstructions: Bool = false

    var body: some View {
        VStack(spacing: 24) {
            Text("Hello, Apple World!")
                .font(.largeTitle.bold())
                .accessibilityIdentifier("helloTitle")

            Text("Built with SwiftUI. Tap below to confirm the greeting or toggle the instructions.")
                .multilineTextAlignment(.center)
                .font(.body)
                .foregroundStyle(.secondary)
                .accessibilityIdentifier("helloSubtitle")

            Button(action: logGreeting) {
                Text(greeting)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Capsule().fill(Color.accentColor.opacity(0.15)))
                    .overlay(
                        Capsule()
                            .stroke(Color.accentColor, lineWidth: 1)
                    )
            }
            .accessibilityIdentifier("helloButton")

            Toggle(isOn: $showInstructions) {
                Text("Show quick tips on screen")
            }
            .toggleStyle(.switch)
            .accessibilityIdentifier("instructionToggle")

            if showInstructions {
                instructionCard
            }

            Spacer()
        }
        .padding(24)
        .background(Color(.systemBackground))
        .onAppear {
            print("[HelloAppleWorld] ContentView initialized; showInstructions=\(showInstructions)")
        }
    }

    // Rendered instruction block for quick-start usage notes.
    private var instructionCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Getting started")
                .font(.headline)
            Text("1. Run on the iOS Simulator or a device using Xcode 15+ (tested with Xcode 15.x/16.x).")
            Text("2. Tap the greeting button to log an event in the debug console.")
            Text("3. Use the toggle above to hide or show these tips.")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(RoundedRectangle(cornerRadius: 12).fill(Color(.secondarySystemBackground)))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color(.separator), lineWidth: 1)
        )
        .accessibilityIdentifier("instructionCard")
    }

    // Tap handler with debug log for easy tracing.
    private func logGreeting() {
        print("[HelloAppleWorld] Greeting tapped: \(greeting)")
    }
}

#Preview {
    ContentView()
}
