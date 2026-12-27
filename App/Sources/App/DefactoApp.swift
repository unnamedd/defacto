//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import MenuUI
import SwiftUI

@main
struct DefactoApp: App {
  private let services: AppServices

  init() {
    services = AppServices()
    services.start()
  }

  var body: some Scene {
    MenuBarExtra {
      BrowserPanel(viewModel: services.panelViewModel)
    } label: {
      MenuBarLabel(switcher: services.models.switcher, appIcon: services.models.appIcon)
    }
    .menuBarExtraStyle(.window)
  }
}
