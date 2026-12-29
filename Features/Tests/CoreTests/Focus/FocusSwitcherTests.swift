//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
import Testing

@MainActor
struct FocusSwitcherTests {

  // MARK: - Private Properties

  private let system: SystemBrowsersMock
  private let store = FocusRuleStoreMock()
  private let switcher: BrowserSwitcher
  private let focusSwitcher: FocusSwitcher

  // MARK: - Initializer

  init() {
    let browsers = ["crest", "helium", "safari"].map {
      Browser(identifier: $0, name: $0, applicationURL: URL(filePath: "/\($0).app"))
    }

    system = SystemBrowsersMock(browsers: browsers, defaultIdentifier: "safari")
    switcher = BrowserSwitcher(catalog: system, reader: system, writer: system)
    focusSwitcher = FocusSwitcher(switcher: switcher, store: store)
  }

  // MARK: - Tests

  @Test
  func `uses one browser during the Focus and the other after it`() async {
    await focusSwitcher.apply(FocusRule(duringIdentifier: "crest", outsideIdentifier: "helium"))
    #expect(system.defaultIdentifier == "crest")

    await focusSwitcher.apply(nil)
    #expect(system.defaultIdentifier == "helium")
  }

  @Test
  func `keeps the browser after the Focus when none is chosen for outside it`() async {
    await focusSwitcher.apply(FocusRule(duringIdentifier: "crest", outsideIdentifier: nil))
    await focusSwitcher.apply(nil)

    #expect(system.defaultIdentifier == "crest")
  }

  @Test
  func `returns to the outside browser after the app restarts`() async {
    await focusSwitcher.apply(FocusRule(duringIdentifier: "crest", outsideIdentifier: "helium"))

    await FocusSwitcher(switcher: switcher, store: store).apply(nil)

    #expect(system.defaultIdentifier == "helium")
  }

  @Test
  func `a repeated rule keeps the browser picked by hand`() async {
    let rule = FocusRule(duringIdentifier: "crest", outsideIdentifier: "helium")
    await focusSwitcher.apply(rule)
    await switcher.switchDefault(toBrowserWith: "safari")

    await focusSwitcher.apply(rule)

    #expect(system.defaultIdentifier == "safari")
  }

  @Test
  func `knows the browser of the Focus, also after another one is picked by hand and the app restarts`() async throws {
    let crest = try #require(switcher.browsers.first { $0.id == "crest" })
    let safari = try #require(switcher.browsers.first { $0.id == "safari" })

    await focusSwitcher.apply(FocusRule(duringIdentifier: "crest", outsideIdentifier: nil))
    await switcher.switchDefault(to: safari)

    #expect(focusSwitcher.isChosen(crest))
    #expect(focusSwitcher.isChosen(safari) == false)
    #expect(FocusSwitcher(switcher: switcher, store: store).isChosen(crest))

    await focusSwitcher.apply(nil)
    #expect(focusSwitcher.isChosen(crest) == false)
  }

  @Test
  func `changes back only after a Focus with an outside browser`() async {
    #expect(focusSwitcher.changesBack == false)

    await focusSwitcher.apply(FocusRule(duringIdentifier: "crest", outsideIdentifier: nil))
    #expect(focusSwitcher.changesBack == false)

    await focusSwitcher.apply(FocusRule(duringIdentifier: "crest", outsideIdentifier: "helium"))
    #expect(focusSwitcher.changesBack)

    await focusSwitcher.apply(nil)
    #expect(focusSwitcher.changesBack == false)
  }

  @Test
  func `reports only a browser that really changed`() async {
    var changes: [String] = []
    focusSwitcher.browserChanged = { changes.append($0.id) }

    await focusSwitcher.apply(FocusRule(duringIdentifier: "safari", outsideIdentifier: "helium"))
    #expect(changes.isEmpty)

    await focusSwitcher.apply(nil)
    #expect(changes == ["helium"])

    await focusSwitcher.apply(FocusRule(duringIdentifier: "gone", outsideIdentifier: nil))
    #expect(changes == ["helium"])
  }

  @Test
  func `does nothing when no Focus was active`() async {
    await focusSwitcher.apply(nil)

    #expect(system.writes.isEmpty)
  }

  @Test
  func `ignores a browser that is no longer installed`() async {
    await focusSwitcher.apply(FocusRule(duringIdentifier: "gone", outsideIdentifier: nil))

    #expect(system.writes.isEmpty)
  }
}
