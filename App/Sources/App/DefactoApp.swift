//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import MenuUI
import SwiftUI

@main
struct DefactoApp: App {
  #if DEBUG
    /// Tells Defacto Debug from the released app when both are in the menu bar.
    private static let menuBarTint: Color? = DebugMenuBarIcon.tint
  #else
    private static let menuBarTint: Color? = nil
  #endif

  @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

  private let services: AppServices

  private var isIconVisible: Binding<Bool> {
    let presence = services.models.menuBarPresence
    return Binding(get: { presence.isVisible }, set: presence.iconChanged)
  }

  init() {
    services = AppServices()
    services.start()
    appDelegate.openedByUser = services.openedByUser
  }

  var body: some Scene {
    MenuBarExtra(isInserted: isIconVisible) {
      BrowserPanel(viewModel: services.panelViewModel)
    } label: {
      MenuBarLabel(
        switcher: services.models.switcher,
        appIcon: services.models.appIcon,
        tint: Self.menuBarTint,
      )
    }
    .menuBarExtraStyle(.window)
    .commands {
      QuitCommands(viewModel: services.panelViewModel)
    }
  }
}
