//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

@MainActor
extension BrowserItem {
  init(_ browser: Browser, models: PanelModels) {
    self.init(
      id: browser.id,
      name: browser.name,
      icon: { models.icons.icon(for: browser, pixels: $0) },
      isDefault: models.switcher.isDefault(browser),
      isHidden: models.hiddenBrowsers.contains(browser),
      select: {
        Task {
          await models.switcher.switchDefault(to: browser)
        }
      },
      open: { models.launcher.open(browser) },
      showInFinder: { models.launcher.showInFinder(browser) },
      hide: { models.hiddenBrowsers.hide(browser) },
      show: { models.hiddenBrowsers.show(browser) },
    )
  }
}
