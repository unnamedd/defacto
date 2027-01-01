//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core
import Foundation
@testable import MenuUI
import ReleaseNotes
import Testing
import UpdateFlow

extension BrowserPanel.ViewModel {
  static func mock(
    system: SystemMock = SystemMock(),
    update: SoftwareUpdate = SoftwareUpdate(),
    hiddenStore: any HiddenBrowsersStore = HiddenBrowsersStoreMock(),
    focusStore: any FocusRuleStore = FocusRuleStoreMock(),
    quitStore: any QuitConfirmationStore = QuitConfirmationStoreMock(),
    actions: PanelActions = PanelActions(checkForUpdates: {}, openFocusSettings: {}, quit: {}),
  ) throws -> BrowserPanel.ViewModel {
    let switcher = BrowserSwitcher(catalog: system, reader: system, writer: system)

    return try BrowserPanel.ViewModel(
      info: AboutInfo(
        name: "",
        version: "",
        build: "",
        systemVersion: "",
        copyright: "",
        repositoryURL: #require(URL(string: "https://example.com")),
        changelog: Changelog(markdown: ""),
      ),
      models: PanelModels(
        switcher: switcher,
        hiddenBrowsers: HiddenBrowsers(store: hiddenStore),
        focusSwitcher: FocusSwitcher(switcher: switcher, store: focusStore),
        icons: system,
        launcher: system,
        appIcon: AppIcon(store: system, changer: system),
        menuBarPresence: MenuBarPresence(store: MenuBarPresenceStoreMock()),
        launchAtLogin: LaunchAtLogin(loginItem: system),
        confirmation: AutomaticConfirmation(permission: system),
        update: update,
        quitConfirmation: QuitConfirmation(store: quitStore),
      ),
      actions: actions,
    )
  }
}
