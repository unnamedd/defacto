import Core

/// The objects the panel shows.
@MainActor
public struct PanelModels {
  public let switcher: BrowserSwitcher
  let icons: any BrowserIconProvider
  public let appIcon: AppIcon
  let launchAtLogin: LaunchAtLogin
  let confirmation: AutomaticConfirmation
  let update: SoftwareUpdate
  let quitConfirmation: QuitConfirmation

  public init(
    switcher: BrowserSwitcher,
    icons: any BrowserIconProvider,
    appIcon: AppIcon,
    launchAtLogin: LaunchAtLogin,
    confirmation: AutomaticConfirmation,
    update: SoftwareUpdate,
    quitConfirmation: QuitConfirmation,
  ) {
    self.switcher = switcher
    self.icons = icons
    self.appIcon = appIcon
    self.launchAtLogin = launchAtLogin
    self.confirmation = confirmation
    self.update = update
    self.quitConfirmation = quitConfirmation
  }

  /// Reads everything that can change outside the app again.
  public func refresh() {
    switcher.refresh()
    launchAtLogin.refresh()
    confirmation.refresh()
  }
}
