//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
@testable import MenuUI
import Testing

// MARK: - QuitTests

@MainActor
struct QuitTests {
  private final class Counter {
    var quits = 0
  }

  private let counter = Counter()
  private let store = QuitConfirmationStoreMock()

  @Test
  func `asks before it quits`() throws {
    let panel = try panel()
    panel.requestQuit()

    #expect(panel.card == .quit)
    #expect(counter.quits == 0)
  }

  @Test
  func `quits right away when the user does not want to be asked`() throws {
    store.isQuitConfirmationNeeded = false
    let panel = try panel()
    panel.requestQuit()

    #expect(panel.card == nil)
    #expect(counter.quits == 1)
  }

  @Test
  func `keeps asking unless told otherwise`() throws {
    let panel = try panel()
    panel.requestQuit()
    panel.quit()

    #expect(store.isQuitConfirmationNeeded)
    #expect(counter.quits == 1)
  }

  @Test
  func `closes the question without quitting, also when the user just chose not to be asked`() throws {
    let panel = try panel()
    panel.requestQuit()
    panel.models.quitConfirmation.isNeeded = false
    #expect(store.isQuitConfirmationNeeded == false)

    panel.requestQuit()
    #expect(panel.card == nil)
    #expect(counter.quits == 0)

    panel.requestQuit()
    #expect(counter.quits == 1)
  }

  @Test
  func `the shortcut asks first, and quits when it is pressed again`() throws {
    let panel = try panel()
    panel.cards.open(.settings)

    panel.quitShortcutPressed(isRepeat: false)
    #expect(panel.card == .quit)

    panel.quitShortcutPressed(isRepeat: true)
    #expect(panel.card == .quit)
    #expect(counter.quits == 0)

    panel.quitShortcutPressed(isRepeat: false)
    #expect(counter.quits == 1)
  }
}

// MARK: - Private Methods

private extension QuitTests {
  func panel() throws -> BrowserPanel.ViewModel {
    try .mock(
      quitStore: store,
      actions: PanelActions(checkForUpdates: {}, openFocusSettings: {}, quit: { counter.quits += 1 }),
    )
  }
}
