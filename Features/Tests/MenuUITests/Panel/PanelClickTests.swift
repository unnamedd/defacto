//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

@testable import MenuUI
import Testing

@MainActor
struct PanelClickTests {
  @Test(arguments: [PanelCard.settings, .tips, .changelog, .quit])
  func `a click in the panel closes the card`(card: PanelCard) throws {
    let panel = try BrowserPanel.ViewModel.mock()
    panel.cards.open(card)
    panel.panelClicked()

    #expect(panel.card == nil)
  }

  @Test
  func `the steps for System Settings stay`() throws {
    let panel = try BrowserPanel.ViewModel.mock()
    panel.cards.open(.focusGuide)
    panel.cards.keepOpen()
    panel.panelClicked()

    #expect(panel.card == .focusGuide)
  }
}
