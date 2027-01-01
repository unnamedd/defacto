//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core
@testable import MenuUI
import Testing

// MARK: - TipsCardViewModelTests

@MainActor
struct TipsCardViewModelTests {
  private let cards = PanelCards()
  private let system = SystemMock()

  @Test
  func `the Focus tip comes first, and its steps stay open next to System Settings`() {
    var isOpened = false
    viewModel { isOpened = true }.follow(.focus)

    #expect(Tip.allCases.first == .focus)
    #expect(isOpened)
    #expect(cards.opened == .focusGuide)
    #expect(cards.previous == .tips)
    #expect(cards.staysOpen)
  }

  @Test
  func `a tip the user follows is done`() {
    let viewModel = viewModel()
    #expect(viewModel.status(of: .login) == .action("Turn On", .power))

    viewModel.follow(.login)
    #expect(viewModel.status(of: .login) == .done)
  }

  @Test
  func `other cards lead back to the tips`() {
    let viewModel = viewModel()
    viewModel.follow(.confirmation)

    #expect(cards.opened == .permission)
    #expect(cards.previous == .tips)
  }
}

// MARK: - Private Methods

private extension TipsCardViewModelTests {
  func viewModel(openFocusSettings: @escaping () -> Void = {}) -> TipsCard.ViewModel {
    cards.open(.tips)
    return TipsCard.ViewModel(
      cards: cards,
      confirmation: AutomaticConfirmation(permission: system),
      launchAtLogin: LaunchAtLogin(loginItem: system),
      openFocusSettings: openFocusSettings,
    )
  }
}
