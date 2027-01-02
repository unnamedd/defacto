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
    .package(url: "https://github.com/unnamedd/design-system", exact: "0.4.0"),
  ],
  targets: [
    .target(name: "Core"),
    .target(
      name: "Platform",
      dependencies: ["Core", .product(name: "AppSettings", package: "design-system")],
    ),
    .target(
      name: "MenuUI",
      dependencies: [
        "Core",
        .product(name: "AppSettings", package: "design-system"),
        .product(name: "DesignSystem", package: "design-system"),
        .product(name: "MenuBar", package: "design-system"),
        .product(name: "Notices", package: "design-system"),
        .product(name: "ReleaseNotes", package: "design-system"),
        .product(name: "Tips", package: "design-system"),
        .product(name: "UpdateFlow", package: "design-system"),
      ],
      resources: [.process("Resources")],
    ),
    .target(name: "Focus", dependencies: ["Core"]),
    .testTarget(name: "CoreTests", dependencies: ["Core"]),
    .testTarget(name: "PlatformTests", dependencies: ["Platform"]),
    .testTarget(name: "MenuUITests", dependencies: ["MenuUI"]),
  ],
)
