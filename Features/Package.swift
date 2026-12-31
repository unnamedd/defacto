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
    .library(name: "Updates", targets: ["Updates"]),
  ],
  dependencies: [
    .package(url: "https://github.com/unnamedd/design-system", exact: "0.1.0"),
    .package(url: "https://github.com/sparkle-project/Sparkle", from: "2.11.1"),
  ],
  targets: [
    .target(name: "Core"),
    .target(name: "Platform", dependencies: ["Core"]),
    .target(
      name: "MenuUI",
      dependencies: [
        "Core",
        .product(name: "DesignSystem", package: "design-system"),
        .product(name: "MenuBar", package: "design-system"),
      ],
      resources: [.process("Resources")],
    ),
    .target(name: "Focus", dependencies: ["Core"]),
    .target(name: "Updates", dependencies: ["Core", .product(name: "Sparkle", package: "Sparkle")]),
    .testTarget(name: "CoreTests", dependencies: ["Core"]),
    .testTarget(name: "PlatformTests", dependencies: ["Platform"]),
    .testTarget(name: "UpdatesTests", dependencies: ["Updates"]),
    .testTarget(name: "MenuUITests", dependencies: ["MenuUI"]),
  ],
)
