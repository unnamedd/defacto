//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
import Notices
import SwiftUI

extension Notice {
  static func browserChanged(to browser: Browser, models: PanelModels, action: @escaping () -> Void) -> Notice {
    Notice(
      topic: .browser,
      title: browser.name,
      detail: String(localized: "Set as default by Defacto"),
      duration: .seconds(3),
      action: action,
      mark: models.focusSwitcher.isChosen(browser) ? AnyView(FocusMoon(isShown: true)) : nil,
    ) {
      BrowserPicture(
        icon: { models.icons.icon(for: browser, pixels: $0) },
        badge: models.appIcon.style.artwork,
      )
    }
  }

  static func updateAvailable(
    version: String,
    style: IconStyle,
    seen: @escaping () -> Void,
    action: @escaping () -> Void,
  ) -> Notice {
    Notice(
      topic: .update,
      title: String(localized: "Defacto \(version) is here"),
      detail: String(localized: "Click to update"),
      duration: .seconds(6),
      seen: seen,
      action: action,
    ) {
      style.artwork
        .resizable()
        .frame(width: Notice.pictureSide, height: Notice.pictureSide)
    }
  }
}
