# HelloAppleWorld

A minimal SwiftUI "Hello, Apple World!" sample tailored for Xcode 15/16 ("Xcode 26" request interpreted as current releases). The project keeps a human-friendly structure, inline documentation, and built-in debug logging for quick diagnostics.

## Quick start (macOS with Xcode)
1. Install Xcode 15 or newer from the Mac App Store (Apple Silicon or Intel).
2. Clone this repository and open a terminal in the project root.
3. Run `./scripts/bootstrap.sh` to verify Xcode command-line tools and enumerate the project.
4. Open `HelloAppleWorld/HelloAppleWorld.xcodeproj` in Xcode.
5. Select an iOS Simulator (iOS 17+) or a connected device, then press **Run**. You will see on-screen instructions and can tap the greeting to log debug output.

## Platform notes
- **macOS**: Fully supported for building and running via Xcode.
- **Linux / Windows / Raspberry Pi**: Xcode is unavailable; you can still read the SwiftUI source files, but building requires a Mac. If you need a preview, open the files in a Swift-aware editor for syntax highlighting.

## Project structure
- `HelloAppleWorld/HelloAppleWorldApp.swift`: App entry point with launch logging.
- `HelloAppleWorld/ContentView.swift`: Main UI with greeting button, inline instructions, and debug prints.
- `HelloAppleWorld/Assets.xcassets`: Asset catalog stub (add your own app icon images if desired).
- `HelloAppleWorld/Info.plist`: Bundle metadata (manually maintained).
- `HelloAppleWorld/HelloAppleWorld.xcodeproj`: Build settings and target graph.
- `scripts/bootstrap.sh`: Quick environment verifier for Mac setups.

## Usage tips
- The UI includes on-screen guidance; no README required for end users.
- Debug logs appear in Xcode's console when the app launches or the greeting is tapped.
- Update `PRODUCT_BUNDLE_IDENTIFIER` in the project settings before distributing or signing builds.

## Deployment
- Choose your preferred simulator/device in Xcode and run. For App Store distribution, add your Apple Developer Team ID in the project settings and provide production app icons in `Assets.xcassets`.
