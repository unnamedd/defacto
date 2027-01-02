//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core
@testable import MenuUI
import Testing

// MARK: - TipsViewModelTests

@MainActor
struct TipsViewModelTests {
  private let cards = PanelCards()
  private let system = SystemMock()

  @Test
  func `the Focus tip comes first, and only shows its steps`() {
    var isOpened = false
    viewModel { isOpened = true }.follow(.focus)

    #expect(Tip.allCases.first == .focus)
    #expect(isOpened == false)
    #expect(cards.opened == .focusGuide)
    #expect(cards.previous == .tips)
  }

  @Test
  func `the steps stay open next to System Settings`() {
    var isOpened = false
    let viewModel = viewModel { isOpened = true }
    viewModel.follow(.focus)
    viewModel.showFocusSettings()

    #expect(isOpened)
    #expect(cards.opened == .focusGuide)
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

private extension TipsViewModelTests {
  func viewModel(openFocusSettings: @escaping () -> Void = {}) -> TipsViewModel {
    cards.open(.tips)
    return TipsViewModel(
      cards: cards,
      confirmation: AutomaticConfirmation(permission: system),
      launchAtLogin: LaunchAtLogin(loginItem: system),
      openFocusSettings: openFocusSettings,
    )
  }
}
