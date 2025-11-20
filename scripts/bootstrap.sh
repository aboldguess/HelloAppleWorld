#!/usr/bin/env bash
# File: scripts/bootstrap.sh
# Purpose: Mini README - Quick environment verifier for the HelloAppleWorld iOS sample.
# Structure: Checks for Xcode command-line tools and lists project targets to ensure the IDE can load the project.
# Notes: Safe to run multiple times; exits non-zero if Xcode tooling is missing.
set -euo pipefail

echo "[HelloAppleWorld] Verifying Xcode command-line tools..."
if ! command -v xcodebuild >/dev/null 2>&1; then
  echo "[Error] xcodebuild is not available. Install Xcode 15+ (tested against Xcode 15/16) from the Mac App Store." >&2
  exit 1
fi

PROJECT_PATH="$(cd "$(dirname "$0")/.." && pwd)/HelloAppleWorld/HelloAppleWorld.xcodeproj"

echo "[HelloAppleWorld] Inspecting project at: ${PROJECT_PATH}"
xcodebuild -list -project "${PROJECT_PATH}" || {
  echo "[Error] Unable to read project. Ensure the .xcodeproj is intact." >&2
  exit 1
}

echo "[HelloAppleWorld] Environment looks good. Open the project in Xcode to run on a simulator or device."
