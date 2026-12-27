//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
import OSLog
import Sparkle

/// Checks for new versions with Sparkle, once a day and when the user asks.
@MainActor
public final class SparkleUpdateChecker {

  // MARK: - Private Properties

  private static let publicKey = "SUPublicEDKey"

  private let update: SoftwareUpdate
  private let userDriver: SparkleUserDriver
  private let updater: SPUUpdater
  private let hasPublicKey: Bool
  private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "Updates", category: "SparkleUpdateChecker")
  private var isRunning = false

  // MARK: - Initializer

  public init(update: SoftwareUpdate, bundle: Bundle = .main) {
    self.update = update
    userDriver = SparkleUserDriver(update: update)
    updater = SPUUpdater(hostBundle: bundle, applicationBundle: bundle, userDriver: userDriver, delegate: nil)
    hasPublicKey = (bundle.object(forInfoDictionaryKey: Self.publicKey) as? String)?.isEmpty == false
  }

  // MARK: - Methods

  /// Does nothing in builds without a public key, because Sparkle could not verify a download.
  public func start() {
    guard hasPublicKey
    else {
      return
    }

    do {
      try updater.start()
      isRunning = true
    }
    catch {
      logger.error("Updates not started: \(error.localizedDescription, privacy: .public)")
    }
  }

  public func checkForUpdates() {
    guard isRunning
    else {
      update.show(.failed(message: String(localized: "This build can’t check for updates.")))
      return
    }

    updater.checkForUpdates()
  }
}
