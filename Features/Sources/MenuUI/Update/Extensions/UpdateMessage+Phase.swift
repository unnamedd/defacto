import Core
import Foundation

extension UpdateMessage {
  init(phase: UpdatePhase, currentVersion: String) {
    switch phase {
    case .checking,
         .idle:
      self.init(
        symbol: .search,
        title: "Looking for something new…",
        detail: "You have Defacto \(currentVersion).",
        isInProgress: true,
      )

    case .upToDate:
      self.init(
        symbol: .seal,
        title: "You’re all set",
        detail: "Defacto \(currentVersion) is the latest version.",
      )

    case let .available(version):
      self.init(
        symbol: .sparkles,
        title: "Defacto \(version) is here",
        detail: "You have \(currentVersion). Updating takes a moment, and Defacto reopens by itself.",
      )

    case let .downloading(progress):
      self.init(
        symbol: .downloadFilled,
        title: "Downloading the update",
        detail: progress.map { "\($0.formatted(.percent.precision(.fractionLength(0)))) done" } ?? "Starting…",
        isInProgress: true,
        progress: progress,
      )

    case .preparing:
      self.init(
        symbol: .package,
        title: "Unpacking the update",
        detail: "Nearly there.",
        isInProgress: true,
      )

    case .installing:
      self.init(
        symbol: .wand,
        title: "Installing the update",
        detail: "Defacto will reopen by itself.",
        isInProgress: true,
      )

    case let .failed(message):
      self.init(symbol: .warning, title: "That didn’t work", detail: message)
    }
  }
}
