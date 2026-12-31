//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
@testable import MenuUI
import Testing
import UpdateFlow

@MainActor
struct EscapeTests {

  // MARK: - Private Properties

  private let update = SoftwareUpdate()
  private let panel: BrowserPanel.ViewModel

  // MARK: - Initializer

  init() throws {
    panel = try .mock(update: update)
  }

  // MARK: - Tests

  @Test(arguments: [PanelCard.settings, .tips, .changelog, .permission, .focusGuide, .hideIcon, .quit])
  func `closes the card first, and then the panel`(card: PanelCard) {
    #expect(panel.canCloseCard == false)

    panel.cards.open(card)
    #expect(panel.canCloseCard)

    panel.closeCard()
    #expect(panel.card == nil)
    #expect(panel.canCloseCard == false)
  }

  @Test
  func `closes a card that came from another one at once`() {
    panel.cards.open(.settings)
    panel.cards.push(.changelog)
    panel.closeCard()

    #expect(panel.card == nil)
  }

  @Test
  func `puts an update off`() {
    update.show(.available(version: "2.0"))
    panel.closeCard()

    #expect(panel.card == nil)
  }

  @Test(arguments: [UpdatePhase.downloading(progress: 0.4), .preparing, .installing])
  func `never stops an update that is on its way`(phase: UpdatePhase) {
    update.show(phase)
    panel.cards.open(.settings)
    panel.closeCard()

    #expect(panel.card == .update)
    #expect(panel.canCloseCard == false)
  }
}
