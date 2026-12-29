//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation

@MainActor
extension Notice {
  static func browserChanged(to browser: Browser, models: PanelModels, action: @escaping () -> Void) -> Notice {
    Notice(
      topic: .browser,
      picture: .browser(
        icon: { models.icons.icon(for: browser, pixels: $0) },
        badge: models.appIcon.style.artwork,
      ),
      title: browser.name,
      isChosenByFocus: models.focusSwitcher.isChosen(browser),
      detail: String(localized: "Set as default by Defacto"),
      duration: .seconds(3),
      action: action,
    )
  }

  static func updateAvailable(
    version: String,
    style: IconStyle,
    seen: @escaping () -> Void,
    action: @escaping () -> Void,
  ) -> Notice {
    Notice(
      topic: .update,
      picture: .artwork(style.artwork),
      title: String(localized: "Defacto \(version) is here"),
      detail: String(localized: "Click to update"),
      duration: .seconds(6),
      seen: seen,
      action: action,
    )
  }
}
