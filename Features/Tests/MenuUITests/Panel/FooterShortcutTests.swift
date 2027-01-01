//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import MenuBar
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
  func `only the shortcut for Quit belongs to a menu command`() {
    #expect(FooterItem.allCases.filter { $0.reactsToShortcut == false } == [.quit])
  }

  @Test
  func `the keys look like the ones in a menu`() {
    #expect(FooterItem.allCases.map(\.shortcut.symbols) == ["⌘,", "⌘?", "⌘U", "⌘Q"])
  }
}
