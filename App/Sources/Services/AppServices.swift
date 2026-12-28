//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core
import Focus
import MenuUI
import Platform
import Updates

// MARK: - AppServices

/// Creates the app's objects and connects them.
@MainActor
final class AppServices {

  // MARK: - Properties

  let models: PanelModels
  let panelViewModel: BrowserPanel.ViewModel

  // MARK: - Private Properties

  private let focusSwitcher: FocusSwitcher
  private let updateChecker: SparkleUpdateChecker

  // MARK: - Initializer

  init() {
    let update = SoftwareUpdate()
    let permission = AccessibilityDialogPermission()
    let catalog = WorkspaceBrowserCatalog()
    let defaultBrowser = WorkspaceDefaultBrowser()
    let writer = ConfirmingBrowserWriter(writer: defaultBrowser, permission: permission) {
      let identifier = defaultBrowser.defaultBrowserIdentifier()
      return catalog.installedBrowsers().first { $0.id == identifier }?.name
    }
    let switcher = BrowserSwitcher(catalog: catalog, reader: defaultBrowser, writer: writer)

    models = PanelModels(
      switcher: switcher,
      hiddenBrowsers: HiddenBrowsers(store: DefaultsHiddenBrowsersStore()),
      icons: WorkspaceIconProvider(),
      launcher: WorkspaceBrowserLauncher(),
      appIcon: AppIcon(store: DefaultsIconStyleStore(), changer: BundleIconChanger()),
      launchAtLogin: LaunchAtLogin(loginItem: MainAppLoginItem()),
      confirmation: AutomaticConfirmation(permission: permission),
      update: update,
      quitConfirmation: QuitConfirmation(store: DefaultsQuitConfirmationStore()),
    )
    focusSwitcher = FocusSwitcher(switcher: switcher, store: DefaultsFocusRuleStore())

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
  }

  // MARK: - Methods

  func start() {
    FocusIntents.register(
      switcher: models.switcher,
      hiddenBrowsers: models.hiddenBrowsers,
      focusSwitcher: focusSwitcher,
    )
    models.appIcon.restore()
    updateChecker.start()

    Task {
      await FocusIntents.catchUp(focusSwitcher)
    }

    Task {
      await SystemChanges().observe(models.refresh)
    }
  }
}

// MARK: - Private Methods

private extension AppServices {
  static func quit() {
    NSApplication.shared.terminate(nil)
  }
}
