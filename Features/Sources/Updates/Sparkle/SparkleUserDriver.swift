//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
import Sparkle

/// Replaces Sparkle's own windows: every step goes to `SoftwareUpdate`, which the app's views show.
@MainActor
final class SparkleUserDriver: NSObject, SPUUserDriver {

  // MARK: - Private Properties

  private let update: SoftwareUpdate
  private var download = DownloadProgress()

  // MARK: - Initializer

  init(update: SoftwareUpdate) {
    self.update = update
  }

  // MARK: - Checking

  func show(_ request: SPUUpdatePermissionRequest, reply: @escaping (SUUpdatePermissionResponse) -> Void) {
    reply(SUUpdatePermissionResponse(automaticUpdateChecks: true, sendSystemProfile: false))
  }

  func showUserInitiatedUpdateCheck(cancellation: @escaping () -> Void) {
    update.show(.checking, decline: cancellation)
  }

  func showUpdateFound(
    with appcastItem: SUAppcastItem,
    state: SPUUserUpdateState,
    reply: @escaping (SPUUserUpdateChoice) -> Void,
  ) {
    update.show(
      .available(version: appcastItem.displayVersionString),
      accept: { reply(.install) },
      decline: { reply(.dismiss) },
    )
  }

  func showUpdateNotFoundWithError(_ error: any Error, acknowledgement: @escaping () -> Void) {
    update.show(.upToDate)
    acknowledgement()
  }

  func showUpdaterError(_ error: any Error, acknowledgement: @escaping () -> Void) {
    update.show(.failed(message: error.localizedDescription))
    acknowledgement()
  }

  // MARK: - Release Notes

  /// Release notes are read on GitHub.
  func showUpdateReleaseNotes(with downloadData: SPUDownloadData) {}

  func showUpdateReleaseNotesFailedToDownloadWithError(_ error: any Error) {}

  // MARK: - Downloading

  func showDownloadInitiated(cancellation: @escaping () -> Void) {
    download = DownloadProgress()
    update.show(.downloading(progress: nil), decline: cancellation)
  }

  func showDownloadDidReceiveExpectedContentLength(_ expectedContentLength: UInt64) {
    download.expected = expectedContentLength
  }

  func showDownloadDidReceiveData(ofLength length: UInt64) {
    download.received += length
    update.advance(to: .downloading(progress: download.fraction))
  }

  func showDownloadDidStartExtractingUpdate() {
    update.show(.preparing)
  }

  func showExtractionReceivedProgress(_ progress: Double) {}

  // MARK: - Installing

  /// The user already agreed to update, so this does not ask again.
  func showReady(toInstallAndRelaunch reply: @escaping (SPUUserUpdateChoice) -> Void) {
    update.show(.installing)
    reply(.install)
  }

  func showInstallingUpdate(
    withApplicationTerminated applicationTerminated: Bool,
    retryTerminatingApplication: @escaping () -> Void,
  ) {
    update.show(.installing)
  }

  func showUpdateInstalledAndRelaunched(_ relaunched: Bool, acknowledgement: @escaping () -> Void) {
    acknowledgement()
  }

  /// Sparkle also calls this after a result, which should stay visible.
  func dismissUpdateInstallation() {
    switch update.phase {
    case .failed,
         .upToDate: break
    default: update.show(.idle)
    }
  }
}
