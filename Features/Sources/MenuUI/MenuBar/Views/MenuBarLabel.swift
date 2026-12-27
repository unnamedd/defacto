//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import SwiftUI

/// The menu bar item. A menu bar label only shows plain images and text, so the icon is drawn into an image first.
public struct MenuBarLabel: View {
  private static let scale: CGFloat = 2

  private let switcher: BrowserSwitcher
  private let appIcon: AppIcon

  public init(switcher: BrowserSwitcher, appIcon: AppIcon) {
    self.switcher = switcher
    self.appIcon = appIcon
  }

  public var body: some View {
    if let image {
      Image(image, scale: Self.scale, label: description)
        .renderingMode(.template)
    }
  }

  private var image: CGImage? {
    let renderer = ImageRenderer(content: MenuBarIcon(style: appIcon.style, letter: switcher.defaultBrowser?.initial))
    renderer.scale = Self.scale
    return renderer.cgImage
  }

  private var description: Text {
    if let browser = switcher.defaultBrowser {
      Text("Default browser: \(browser.name)")
    }
    else {
      Text("Default browser")
    }
  }
}
