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
  ],
  dependencies: [
  ],
  targets: [
    .target(name: "Core"),
  ],
)
