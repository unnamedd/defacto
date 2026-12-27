import Core
import Foundation

/// Changes the default browser and, when the user allowed it, answers the system's confirmation dialog.
public struct ConfirmingBrowserWriter: DefaultBrowserWriter {
  private static let attempts = 100
  private static let pause = Duration.milliseconds(50)

  private let writer: any DefaultBrowserWriter
  private let permission: any DialogPermission
  private let currentName: () -> String?
  private let dialog = ConfirmationDialog()

  public init(
    writer: any DefaultBrowserWriter,
    permission: any DialogPermission,
    currentName: @escaping () -> String?,
  ) {
    self.writer = writer
    self.permission = permission
    self.currentName = currentName
  }

  public func setDefaultBrowser(_ browser: Browser) async throws {
    guard permission.isGranted, let currentName = currentName()
    else {
      return try await writer.setDefaultBrowser(browser)
    }

    let buttons = ConfirmationButtons(newName: browser.name, currentName: currentName)
    let confirmation = Task { await confirm(buttons) }
    defer { confirmation.cancel() }

    try await writer.setDefaultBrowser(browser)
  }

  /// Waits for the dialog to appear. If it never matches, it stays open for the user to answer.
  private func confirm(_ buttons: ConfirmationButtons) async {
    for _ in 0 ..< Self.attempts where Task.isCancelled == false {
      if dialog.press(buttons) {
        return
      }

      try? await Task.sleep(for: Self.pause)
    }
  }
}
