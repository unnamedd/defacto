//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
@testable import MenuUI
import Testing

// MARK: - HiddenBrowserTests

@MainActor
struct HiddenBrowserTests {
  @Test
  func `a hidden browser moves from the panel to Settings, and back`() throws {
    let store = HiddenBrowsersStoreMock()
    let viewModel = try BrowserPanel.ViewModel.mock(system: makeSystem(), hiddenStore: store)

    viewModel.items[1].hide()
    #expect(viewModel.items.map(\.name) == ["Crest", "Safari"])
    #expect(viewModel.hiddenItems.map(\.name) == ["Firefox"])
    #expect(store.hiddenIdentifiers == ["Firefox"])

    viewModel.hiddenItems[0].show()
    #expect(viewModel.items.map(\.name) == ["Crest", "Firefox", "Safari"])
    #expect(viewModel.hiddenItems.isEmpty)
    #expect(store.hiddenIdentifiers.isEmpty)
  }

  @Test
  func `a hidden browser is in the panel only while it is the default one`() async throws {
    let store = HiddenBrowsersStoreMock()
    store.hiddenIdentifiers = ["Firefox"]
    let viewModel = try BrowserPanel.ViewModel.mock(system: makeSystem(), hiddenStore: store)

    await viewModel.models.switcher.switchDefault(toBrowserWith: "Firefox")
    #expect(viewModel.items.map(\.name) == ["Crest", "Firefox", "Safari"])
    #expect(viewModel.items.filter(\.isHidden).map(\.name) == ["Firefox"])
    #expect(viewModel.hiddenItems.map(\.name) == ["Firefox"])

    await viewModel.models.switcher.switchDefault(toBrowserWith: "Safari")
    #expect(viewModel.items.map(\.name) == ["Crest", "Safari"])
  }

  @Test
  func `a hidden default browser can be brought back from the panel`() throws {
    let store = HiddenBrowsersStoreMock()
    store.hiddenIdentifiers = ["Safari"]
    let viewModel = try BrowserPanel.ViewModel.mock(system: makeSystem(), hiddenStore: store)

    viewModel.items[2].show()

    #expect(viewModel.items.map(\.isHidden) == [false, false, false])
    #expect(store.hiddenIdentifiers.isEmpty)
  }

  @Test
  func `an Option-click hides a browser, but never the default one`() throws {
    let store = HiddenBrowsersStoreMock()
    let viewModel = try BrowserPanel.ViewModel.mock(system: makeSystem(), hiddenStore: store)

    viewModel.items[2].changeVisibility()
    #expect(store.hiddenIdentifiers.isEmpty)

    viewModel.items[1].changeVisibility()
    #expect(store.hiddenIdentifiers == ["Firefox"])
  }

  @Test
  func `an Option-click brings a hidden default browser back`() throws {
    let store = HiddenBrowsersStoreMock()
    store.hiddenIdentifiers = ["Safari"]
    let viewModel = try BrowserPanel.ViewModel.mock(system: makeSystem(), hiddenStore: store)

    viewModel.items[2].changeVisibility()
    #expect(store.hiddenIdentifiers.isEmpty)
  }

  @Test
  func `choosing a browser closes the card, and hiding one does not`() throws {
    let viewModel = try BrowserPanel.ViewModel.mock(system: makeSystem())
    viewModel.cards.open(.settings)

    viewModel.items[0].hide()
    #expect(viewModel.card == .settings)

    viewModel.items[0].select()
    #expect(viewModel.card == nil)
  }
}

// MARK: - Private Methods

private extension HiddenBrowserTests {
  func makeSystem() -> SystemMock {
    let system = SystemMock()
    system.defaultIdentifier = "Safari"
    system.browsers = ["Crest", "Firefox", "Safari"].map {
      Browser(identifier: $0, name: $0, applicationURL: URL(filePath: "/Applications/\($0).app"))
    }

    return system
  }
}
