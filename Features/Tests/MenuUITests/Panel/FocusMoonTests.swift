//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
@testable import MenuUI
import Testing

@MainActor
struct FocusMoonTests {
  @Test
  func `only the browser of the active Focus has the moon`() async throws {
    let system = SystemMock()
    system.browsers = try ["Crest", "Firefox"].map {
      try Browser(identifier: $0, name: $0, applicationURL: #require(URL(string: "file:///Applications/\($0).app")))
    }

    let viewModel = try BrowserPanel.ViewModel.mock(system: system)
    #expect(viewModel.items.map(\.isChosenByFocus) == [false, false])

    await viewModel.models.focusSwitcher.apply(FocusRule(duringIdentifier: "Firefox", outsideIdentifier: nil))
    #expect(viewModel.items.map(\.isChosenByFocus) == [false, true])

    await viewModel.models.focusSwitcher.apply(nil)
    #expect(viewModel.items.map(\.isChosenByFocus) == [false, false])
  }
}
