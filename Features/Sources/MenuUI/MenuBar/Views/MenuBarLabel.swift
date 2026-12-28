//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import SwiftUI

/// The menu bar item. A menu bar label only shows plain images and text, so the icon is drawn into an image first.
public struct MenuBarLabel: View {
  private let switcher: BrowserSwitcher
  private let appIcon: AppIcon

  public init(switcher: BrowserSwitcher, appIcon: AppIcon) {
    self.switcher = switcher
    self.appIcon = appIcon
  }

  public var body: some View {
    Image(nsImage: NSImage(menuBarIcon: icon, description: description))
  }

  private var icon: MenuBarIcon {
    MenuBarIcon(style: appIcon.style, letter: switcher.defaultBrowser?.initial)
  }

  private var description: String {
    switcher.defaultBrowser.map { String(localized: "Default browser: \($0.name)") }
      ?? String(localized: "Default browser")
  }
}
