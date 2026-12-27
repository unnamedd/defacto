//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
import Testing
@testable import Updates

@MainActor
struct SparkleUserDriverTests {
  private struct Failure: LocalizedError {
    let errorDescription: String? = "No connection"
  }

  // MARK: - Private Properties

  private let update = SoftwareUpdate()
  private let driver: SparkleUserDriver

  // MARK: - Initializer

  init() {
    driver = SparkleUserDriver(update: update)
  }

  // MARK: - Tests

  @Test
  func `the result of a check stays visible after Sparkle finishes`() {
    update.follow()
    driver.showUpdateNotFoundWithError(Failure()) {}
    driver.dismissUpdateInstallation()
    #expect(update.phase == .upToDate)

    driver.showUpdaterError(Failure()) {}
    driver.dismissUpdateInstallation()
    #expect(update.phase == .failed(message: "No connection"))
  }

  @Test
  func `reports the download progress`() {
    driver.showDownloadInitiated {}
    #expect(update.phase == .downloading(progress: nil))

    driver.showDownloadDidReceiveExpectedContentLength(200)
    driver.showDownloadDidReceiveData(ofLength: 50)
    #expect(update.phase == .downloading(progress: 0.25))
  }

  @Test
  func `a download can be cancelled after it has started`() {
    var isCancelled = false
    driver.showDownloadInitiated { isCancelled = true }
    driver.showDownloadDidReceiveData(ofLength: 50)

    update.declineStep()

    #expect(isCancelled)
    #expect(update.phase == .idle)
  }

  @Test
  func `installs without asking a second time`() {
    var isAccepted = false
    driver.showReady { isAccepted = $0 == .install }

    #expect(isAccepted)
    #expect(update.phase == .installing)
  }
}
