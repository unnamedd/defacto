//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

@MainActor
extension BrowserItem {
  init(_ browser: Browser, models: PanelModels, selected: @escaping () -> Void) {
    self.init(
      id: browser.id,
      name: browser.name,
      icon: { models.icons.icon(for: browser, pixels: $0) },
      isDefault: models.switcher.isDefault(browser),
      isChosenByFocus: models.focusSwitcher.isChosen(browser),
      isHidden: models.hiddenBrowsers.contains(browser),
      select: {
        selected()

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
