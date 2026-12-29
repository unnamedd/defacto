//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation

// MARK: - ConfirmingBrowserWriter

/// Changes the default browser and, when the user allowed it, answers the system's confirmation dialog.
public struct ConfirmingBrowserWriter: DefaultBrowserWriter {

  // MARK: - Private Properties

  private static let attempts = 100
  private static let pause = Duration.milliseconds(50)

  private let writer: any DefaultBrowserWriter
  private let permission: any DialogPermission
  private let currentBrowser: () -> Browser?
  private let dialog = ConfirmationDialog()

  // MARK: - Initializer

  public init(
    writer: any DefaultBrowserWriter,
    permission: any DialogPermission,
    currentBrowser: @escaping () -> Browser?,
  ) {
    self.writer = writer
    self.permission = permission
    self.currentBrowser = currentBrowser
  }

  // MARK: - Methods

  public func setDefaultBrowser(_ browser: Browser) async throws {
    guard permission.isGranted, let currentBrowser = currentBrowser()
    else {
      return try await writer.setDefaultBrowser(browser)
    }

    let buttons = ConfirmationButtons(newName: browser.dialogName, currentName: currentBrowser.dialogName)
    let confirmation = Task { await confirm(buttons) }
    defer { confirmation.cancel() }

    try await writer.setDefaultBrowser(browser)
  }
}

// MARK: - Private Methods

private extension ConfirmingBrowserWriter {
  /// Waits for the dialog to appear. If it never matches, it stays open for the user to answer.
  func confirm(_ buttons: ConfirmationButtons) async {
    for _ in 0 ..< Self.attempts where Task.isCancelled == false {
      if dialog.press(buttons) {
        return
      }

      try? await Task.sleep(for: Self.pause)
    }
  }
}
