//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation
import Observation
import OSLog

/// Holds and changes whether the app opens at login.
@MainActor
@Observable
public final class LaunchAtLogin {

  // MARK: - Properties

  public private(set) var isEnabled: Bool

  // MARK: - Private Properties

  private let loginItem: any LoginItem
  private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "Core", category: "LaunchAtLogin")

  // MARK: - Initializer

  public init(loginItem: any LoginItem) {
    self.loginItem = loginItem
    isEnabled = loginItem.isEnabled
  }

  // MARK: - Methods

  /// Reads the setting again, because the user can also change it in System Settings.
  public func refresh() {
    isEnabled = loginItem.isEnabled
  }

  public func toggle() {
    do {
      if isEnabled {
        try loginItem.disable()
      }
      else {
        try loginItem.enable()
      }
    }
    catch {
      logger.error("Open at login not changed: \(error.localizedDescription, privacy: .public)")
    }

    refresh()
  }
}
