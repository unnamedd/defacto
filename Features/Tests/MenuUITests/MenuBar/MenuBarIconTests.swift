//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core
import MenuBar
@testable import MenuUI
import Testing

@MainActor
struct MenuBarIconTests {
  @Test(arguments: [IconStyle.crown, .dial, .pointer], ["I", "W", nil])
  func `takes the same space with every letter, and is sharp on every display`(style: IconStyle, letter: String?) {
    let image = NSImage(menuBarIcon: MenuBarIcon(style: style, letter: letter), description: "Safari")

    #expect(image.size == CGSize(width: 20, height: 18))
    #expect(image.representations.map(\.pixelsWide) == [20, 40])
    #expect(image.isTemplate)
    #expect(image.accessibilityDescription == "Safari")
  }

  @Test
  func `keeps its own color when it has one`() {
    let icon = MenuBarIcon(style: .dial, letter: "S")

    #expect(NSImage(menuBarIcon: icon, tint: .purple, description: "Safari").isTemplate == false)
  }
}
