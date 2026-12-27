import Foundation
import Observation
import OSLog

/// Holds and changes whether the app opens at login.
@MainActor
@Observable
public final class LaunchAtLogin {
  public private(set) var isEnabled: Bool

  private let loginItem: any LoginItem
  private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "Core", category: "LaunchAtLogin")

  public init(loginItem: any LoginItem) {
    self.loginItem = loginItem
    isEnabled = loginItem.isEnabled
  }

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
