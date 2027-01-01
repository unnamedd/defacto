//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import AppSettings
import Core
import Focus
import MenuUI
import Platform
import SparkleUpdates
import UpdateFlow

// MARK: - AppServices

/// Creates the app's objects and connects them.
@MainActor
final class AppServices {

  // MARK: - Properties

  let models: PanelModels
  let panelViewModel: BrowserPanel.ViewModel

  // MARK: - Private Properties

  private let updateChecker: SparkleUpdateChecker
  private let hangingPanel: HangingBrowserPanel
  private let announcer: Announcer

  #if DEBUG
    private let debugIcon: DebugMenuBarIcon
  #endif

  // MARK: - Initializer

  init() {
    let update = SoftwareUpdate()
    let permission = AccessibilityDialogPermission()
    let catalog = WorkspaceBrowserCatalog()
    let defaultBrowser = WorkspaceDefaultBrowser()
    let writer = ConfirmingBrowserWriter(writer: defaultBrowser, permission: permission) {
      let identifier = defaultBrowser.defaultBrowserIdentifier()
      return catalog.installedBrowsers().first { $0.id == identifier }
    }
    let switcher = BrowserSwitcher(catalog: catalog, reader: defaultBrowser, writer: writer)

    models = PanelModels(
      switcher: switcher,
      hiddenBrowsers: HiddenBrowsers(store: DefaultsHiddenBrowsersStore()),
      focusSwitcher: FocusSwitcher(switcher: switcher, store: DefaultsFocusRuleStore()),
      icons: WorkspaceIconProvider(),
      launcher: WorkspaceBrowserLauncher(),
      appIcon: AppIcon(store: DefaultsIconStyleStore(), changer: BundleIconChanger()),
      menuBarPresence: MenuBarPresence(store: DefaultsMenuBarPresenceStore()),
      launchAtLogin: LaunchAtLogin(loginItem: MainAppLoginItem()),
      confirmation: AutomaticConfirmation(permission: permission),
      update: update,
      quitConfirmation: QuitConfirmation(store: DefaultsQuitConfirmationStore()),
    )

    let updateChecker = SparkleUpdateChecker(update: update)
    self.updateChecker = updateChecker

    panelViewModel = BrowserPanel.ViewModel(
      info: .defacto,
      models: models,
      actions: PanelActions(
        checkForUpdates: updateChecker.checkForUpdates,
        openFocusSettings: FocusSettings().open,
        quit: AppServices.quit,
      ),
    )

    let hangingPanel = HangingBrowserPanel(viewModel: panelViewModel)
    self.hangingPanel = hangingPanel
    announcer = Announcer(models: models, store: DefaultsAnnouncedUpdateStore(), openPanel: hangingPanel.open)

    #if DEBUG
      debugIcon = DebugMenuBarIcon(presence: models.menuBarPresence, action: hangingPanel.open)
    #endif
  }

  // MARK: - Methods

  func start() {
    FocusIntents.register(
      switcher: models.switcher,
      hiddenBrowsers: models.hiddenBrowsers,
      focusSwitcher: models.focusSwitcher,
    )
    models.focusSwitcher.browserChanged = announcer.browserChanged
    models.appIcon.restore()
    updateChecker.start()

    Task {
      await FocusIntents.catchUp(models.focusSwitcher)
    }

    Task {
      await SystemChanges().observe { [models, announcer] in
        models.refresh()
        announcer.announceUpdate()
      }
    }

    Task {
      await announcer.observeUpdates()
    }

    #if DEBUG
      Task {
        await debugIcon.observe()
      }
    #endif
  }
}

// MARK: - Opening

extension AppServices {
  /// Someone who hid the icon opens the app to get to the panel.
  func openedByUser() {
    if models.menuBarPresence.isWanted == false {
      hangingPanel.open()
    }
  }
}

// MARK: - Private Methods

private extension AppServices {
  static func quit() {
    NSApplication.shared.terminate(nil)
  }
}
