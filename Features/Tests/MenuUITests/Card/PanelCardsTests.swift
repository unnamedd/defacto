//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

@testable import MenuUI
import Testing

@MainActor
struct PanelCardsTests {
  private let cards = PanelCards()

  @Test
  func `the same button opens and closes a card`() {
    cards.toggle(.settings)
    #expect(cards.opened == .settings)

    cards.toggle(.settings)
    #expect(cards.opened == nil)
  }

  @Test
  func `a card opened from another one leads back to it`() {
    cards.open(.settings)
    cards.push(.changelog)
    #expect(cards.previous == .settings)

    cards.goBack()
    #expect(cards.opened == .settings)
    #expect(cards.previous == nil)
  }

  @Test
  func `only the card that asked for it stays open`() {
    cards.open(.permission)
    cards.keepOpen()
    #expect(cards.staysOpen)

    cards.open(.settings)
    #expect(cards.staysOpen == false)
  }

  @Test
  func `closing forgets the way back`() {
    cards.open(.settings)
    cards.push(.changelog)
    cards.close()

    #expect(cards.opened == nil)
    #expect(cards.previous == nil)
  }
}
