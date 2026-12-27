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
  func `keeps asking unless told otherwise`() {
    card().quit()

    #expect(store.isQuitConfirmationNeeded)
    #expect(counter.quits == 1)
  }

  @Test
  func `remembers not to ask again, but only when the user quits`() {
    let cards = PanelCards()
    let card = card(cards: cards)
    card.stopsAsking = true
    cards.close()
    #expect(store.isQuitConfirmationNeeded)

    card.quit()
    #expect(store.isQuitConfirmationNeeded == false)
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

  func card(cards: PanelCards = PanelCards()) -> QuitCard.ViewModel {
    QuitCard.ViewModel(cards: cards, confirmation: QuitConfirmation(store: store)) { counter.quits += 1 }
  }
}
