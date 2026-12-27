//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
@testable import MenuUI
import Testing

@MainActor
struct PermissionCardViewModelTests {

  // MARK: - Private Properties

  private let cards = PanelCards()
  private let system = SystemMock()
  private let viewModel: PermissionCard.ViewModel

  // MARK: - Initializer

  init() {
    viewModel = PermissionCard.ViewModel(
      confirmation: AutomaticConfirmation(permission: system),
      cards: cards,
      readingTime: .milliseconds(10),
    )
    cards.open(.permission)
  }

  // MARK: - Tests

  @Test
  func `stays open next to System Settings until the permission is given`() async throws {
    viewModel.openSettings()
    let watching = Task { await viewModel.watchPermission() }
    try await Task.sleep(for: .milliseconds(100))
    #expect(cards.opened == .permission)
    #expect(cards.staysOpen)

    system.isGranted = true
    await watching.value
    #expect(cards.opened == nil)
  }

  @Test
  func `leaves another card alone`() async {
    system.isGranted = true
    cards.open(.settings)
    await viewModel.watchPermission()
    #expect(cards.opened == .settings)
  }
}
