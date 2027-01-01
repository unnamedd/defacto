//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import MenuBar
import SwiftUI

/// The menu bar item. A menu bar label only shows plain images and text, so the icon is drawn into an image first.
public struct MenuBarLabel: View {
  private let switcher: BrowserSwitcher
  private let appIcon: AppIcon
  private let tint: Color?

  /// Without a tint, macOS colors the icon to match the menu bar.
  public init(switcher: BrowserSwitcher, appIcon: AppIcon, tint: Color? = nil) {
    self.switcher = switcher
    self.appIcon = appIcon
    self.tint = tint
  }

  public var body: some View {
    Image(nsImage: NSImage(menuBarIcon: icon, tint: tint, description: description))
  }

  private var icon: MenuBarIcon {
    MenuBarIcon(style: appIcon.style, letter: switcher.defaultBrowser?.initial)
  }

  private var description: String {
    switcher.defaultBrowser.map { String(localized: "Default browser: \($0.name)") }
      ?? String(localized: "Default browser")
  }
}
