//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

@MainActor
extension HiddenBrowserItem {
  init(_ browser: Browser, models: PanelModels) {
    self.init(
      id: browser.id,
      name: browser.name,
      icon: { models.icons.icon(for: browser, pixels: $0) },
      show: { models.hiddenBrowsers.show(browser) },
    )
  }
}
