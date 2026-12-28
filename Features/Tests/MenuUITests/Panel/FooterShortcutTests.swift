//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

@testable import MenuUI
import SwiftUI
import Testing

// MARK: - FooterShortcutTests

struct FooterShortcutTests {

  // MARK: - Tests

  @Test
  func `every icon has its own shortcut`() {
    let shortcuts = Set(FooterItem.allCases.map(\.shortcut))
    #expect(shortcuts.count == FooterItem.allCases.count)
  }

  @Test
  func `the keys look like the ones in a menu`() {
    #expect(FooterItem.allCases.map(\.shortcut.symbols) == ["⌘,", "⌘?", "⌘U", "⌘Q"])
    #expect(KeyboardShortcut("g", modifiers: [.command, .shift]).symbols == "⇧⌘G")
  }
}
