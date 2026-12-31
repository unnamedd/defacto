//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import DesignSystem
import Foundation

extension UpdateMessage {
  init(phase: UpdatePhase, currentVersion: String) {
    switch phase {
    case .checking,
         .idle:
      self.init(
        symbol: .search,
        title: String(localized: "Looking for something new…"),
        detail: String(localized: "You have Defacto \(currentVersion)."),
        isInProgress: true,
      )

    case .upToDate:
      self.init(
        symbol: .seal,
        title: String(localized: "You’re all set"),
        detail: String(localized: "Defacto \(currentVersion) is the latest version."),
      )

    case let .available(version):
      self.init(
        symbol: .sparkles,
        title: String(localized: "Defacto \(version) is here"),
        detail: String(localized: "You have \(currentVersion). Updating takes a moment, and Defacto reopens by itself."),
      )

    case let .downloading(progress):
      self.init(
        symbol: .downloadFilled,
        title: String(localized: "Downloading the update"),
        detail: progress.map { String(localized: "\($0.formatted(.percent.precision(.fractionLength(0)))) done") }
          ?? String(localized: "Starting…"),
        isInProgress: true,
        progress: progress,
      )

    case .preparing:
      self.init(
        symbol: .package,
        title: String(localized: "Unpacking the update"),
        detail: String(localized: "Nearly there."),
        isInProgress: true,
      )

    case .installing:
      self.init(
        symbol: .wand,
        title: String(localized: "Installing the update"),
        detail: String(localized: "Defacto will reopen by itself."),
        isInProgress: true,
      )

    case let .failed(message):
      self.init(symbol: .warning, title: String(localized: "That didn’t work"), detail: message)
    }
  }
}
