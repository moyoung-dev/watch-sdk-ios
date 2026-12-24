#!/bin/bash
# Run against a booted iOS Simulator. No device SDK or signing identity is required.
set -euo pipefail
cd "$(dirname "$0")/../WatchSample"
target="$(uname -m)-apple-ios16.0-simulator"
export SDKROOT="$(xcrun --sdk iphonesimulator --show-sdk-path)"
work="$(mktemp -d /tmp/watch-sample-check.XXXXXX)"
trap 'rm -rf "$work"' EXIT
cp GuideCatalog.json "$work/"
xcrun --sdk iphonesimulator swiftc -sdk "$SDKROOT" -target "$target" -swift-version 5 \
  DeviceSession.swift Feature.swift GuideSession.swift SimulatorExamples.swift \
  ExampleInput.swift ExampleResponse.swift DelegateExamples.swift InputForm.swift \
  WatchExamples.swift ../Tests/SimulatorChecks/main.swift -o "$work/validate"
xcrun simctl spawn "${1:-booted}" "$work/validate" "$work/GuideCatalog.json"
