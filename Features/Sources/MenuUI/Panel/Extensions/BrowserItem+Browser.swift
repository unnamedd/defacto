//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

@MainActor
extension BrowserItem {
  init(_ browser: Browser, switcher: BrowserSwitcher, icons: any BrowserIconProvider) {
    self.init(
      id: browser.id,
      name: browser.name,
      icon: icons.icon(for: browser),
      isDefault: switcher.isDefault(browser),
    ) {
      Task {
        await switcher.switchDefault(to: browser)
      }
    }
  }
}
