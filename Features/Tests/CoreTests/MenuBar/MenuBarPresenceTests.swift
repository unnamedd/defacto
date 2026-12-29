//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Testing

@MainActor
struct MenuBarPresenceTests {

  // MARK: - Private Properties

  private let store = MenuBarPresenceStoreMock()

  // MARK: - Tests

  @Test
  func `remembers that the icon is hidden, until the user shows it again`() {
    MenuBarPresence(store: store).hide()

    let presence = MenuBarPresence(store: store)
    #expect(presence.isVisible == false)

    presence.show()
    #expect(presence.isVisible)
    #expect(store.isInMenuBar)
  }

  @Test
  func `a hidden icon is only there while the panel is open`() {
    let presence = MenuBarPresence(store: store)
    presence.hide()

    presence.isPanelOpen = true
    #expect(presence.isVisible)

    // SwiftUI reports that the icon is there now.
    presence.iconChanged(isVisible: true)
    #expect(presence.isWanted == false)

    presence.isPanelOpen = false
    #expect(presence.isVisible == false)
  }

  @Test
  func `dragging the icon out of the menu bar hides it`() {
    let presence = MenuBarPresence(store: store)
    presence.iconChanged(isVisible: false)

    #expect(presence.isVisible == false)
    #expect(store.isInMenuBar == false)
  }
}
