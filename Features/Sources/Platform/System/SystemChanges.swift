//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

// MARK: - SystemChanges

/// Reports the moments when the default browser may have changed outside the app.
///
/// macOS sends no public notification for that change, so this uses the closest ones: the app's panel opening,
/// and the user moving to another app, for example out of System Settings.
@MainActor
public struct SystemChanges {

  // MARK: - Private Properties

  private let appCenter: NotificationCenter
  private let workspaceCenter: NotificationCenter

  // MARK: - Initializer

  public init(
    appCenter: NotificationCenter = .default,
    workspaceCenter: NotificationCenter = NSWorkspace.shared.notificationCenter,
  ) {
    self.appCenter = appCenter
    self.workspaceCenter = workspaceCenter
  }

  // MARK: - Methods

  public func observe(_ action: @escaping @MainActor () -> Void) async {
    async let panel: Void = observe(NSWindow.didBecomeKeyNotification, in: appCenter, action)
    async let apps: Void = observe(NSWorkspace.didActivateApplicationNotification, in: workspaceCenter, action)
    _ = await (panel, apps)
  }
}

// MARK: - Private Methods

private extension SystemChanges {
  func observe(
    _ name: Notification.Name,
    in center: NotificationCenter,
    _ action: @escaping @MainActor () -> Void,
  ) async {
    for await _ in center.notifications(named: name).map({ _ in () }) {
      action()
    }
  }
}
