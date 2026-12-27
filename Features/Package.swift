// swift-tools-version: 6.2
import PackageDescription

let package = Package(
  name: "Features",
  defaultLocalization: "en",
  platforms: [
    .macOS("27.0"),
  ],
  products: [
    .library(name: "Core", targets: ["Core"]),
    .library(name: "Platform", targets: ["Platform"]),
    .library(name: "MenuUI", targets: ["MenuUI"]),
    .library(name: "Focus", targets: ["Focus"]),
  ],
  dependencies: [
  ],
  targets: [
    .target(name: "Core"),
    .target(name: "Platform", dependencies: ["Core"]),
    .target(name: "MenuUI", dependencies: ["Core"], resources: [.process("Resources")]),
    .target(name: "Focus", dependencies: ["Core"]),
    .testTarget(name: "CoreTests", dependencies: ["Core"]),
    .testTarget(name: "PlatformTests", dependencies: ["Platform"]),
    .testTarget(name: "MenuUITests", dependencies: ["MenuUI"]),
  ],
)
