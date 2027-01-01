//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core
import UpdateFlow

/// The objects the panel shows.
@MainActor
public struct PanelModels {

  // MARK: - Properties

  public let switcher: BrowserSwitcher
  public let hiddenBrowsers: HiddenBrowsers
  public let focusSwitcher: FocusSwitcher
  let icons: any BrowserIconProvider
  let launcher: any BrowserLauncher
  public let appIcon: AppIcon
  public let menuBarPresence: MenuBarPresence
  let launchAtLogin: LaunchAtLogin
  let confirmation: AutomaticConfirmation
  let update: SoftwareUpdate
  let quitConfirmation: QuitConfirmation

  // MARK: - Initializer

  public init(
    switcher: BrowserSwitcher,
    hiddenBrowsers: HiddenBrowsers,
    focusSwitcher: FocusSwitcher,
    icons: any BrowserIconProvider,
    launcher: any BrowserLauncher,
    appIcon: AppIcon,
    menuBarPresence: MenuBarPresence,
    launchAtLogin: LaunchAtLogin,
    confirmation: AutomaticConfirmation,
    update: SoftwareUpdate,
    quitConfirmation: QuitConfirmation,
  ) {
    self.switcher = switcher
    self.hiddenBrowsers = hiddenBrowsers
    self.focusSwitcher = focusSwitcher
    self.icons = icons
    self.launcher = launcher
    self.appIcon = appIcon
    self.menuBarPresence = menuBarPresence
    self.launchAtLogin = launchAtLogin
    self.confirmation = confirmation
    self.update = update
    self.quitConfirmation = quitConfirmation
  }

  // MARK: - Methods

  /// Reads everything that can change outside the app again.
  public func refresh() {
    switcher.refresh()
    launchAtLogin.refresh()
    confirmation.refresh()
  }
}
