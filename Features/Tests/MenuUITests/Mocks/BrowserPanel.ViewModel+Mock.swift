//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
@testable import MenuUI
import Testing

extension BrowserPanel.ViewModel {
  static func mock(
    system: SystemMock = SystemMock(),
    update: SoftwareUpdate = SoftwareUpdate(),
    hiddenStore: any HiddenBrowsersStore = HiddenBrowsersStoreMock(),
    quitStore: any QuitConfirmationStore = QuitConfirmationStoreMock(),
    actions: PanelActions = PanelActions(checkForUpdates: {}, openFocusSettings: {}, quit: {}),
  ) throws -> BrowserPanel.ViewModel {
    try BrowserPanel.ViewModel(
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
        switcher: BrowserSwitcher(catalog: system, reader: system, writer: system),
        hiddenBrowsers: HiddenBrowsers(store: hiddenStore),
        icons: system,
        launcher: system,
        appIcon: AppIcon(store: system, changer: system),
        launchAtLogin: LaunchAtLogin(loginItem: system),
        confirmation: AutomaticConfirmation(permission: system),
        update: update,
        quitConfirmation: QuitConfirmation(store: quitStore),
      ),
      actions: actions,
    )
  }
}
