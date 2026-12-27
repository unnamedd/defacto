//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

@testable import Core
import Foundation
import Testing

// MARK: - BrowserSwitcherTests

@MainActor
struct BrowserSwitcherTests {
  private let safari = Browser(identifier: "safari", name: "Safari", applicationURL: URL(filePath: "/Safari.app"))
  private let firefox = Browser(identifier: "firefox", name: "Firefox", applicationURL: URL(filePath: "/Firefox.app"))

  @Test
  func `starts with the system's browsers and default`() {
    let (switcher, _) = makeSwitcher()

    #expect(switcher.browsers == [firefox, safari])
    #expect(switcher.isDefault(safari))
    #expect(switcher.isDefault(firefox) == false)
  }

  @Test
  func `switches the default browser`() async {
    let (switcher, system) = makeSwitcher()

    await switcher.switchDefault(to: firefox)

    #expect(system.writes == [firefox.id])
    #expect(switcher.isDefault(firefox))
    #expect(switcher.isDefault(safari) == false)
  }

  @Test
  func `keeps the current default when the change is declined`() async {
    let (switcher, system) = makeSwitcher()
    system.declinesChanges = true

    await switcher.switchDefault(to: firefox)

    #expect(switcher.isDefault(safari))
  }

  @Test
  func `does not ask the system again for the current default`() async {
    let (switcher, system) = makeSwitcher()

    await switcher.switchDefault(to: safari)

    #expect(system.writes.isEmpty)
  }

  @Test
  func `refresh picks up changes made outside the app`() {
    let (switcher, system) = makeSwitcher()
    system.browsers = [firefox]
    system.defaultIdentifier = firefox.id

    switcher.refresh()

    #expect(switcher.browsers == [firefox])
    #expect(switcher.isDefault(firefox))
  }

  @Test
  func `gives the first letter of the default browser`() async {
    let (switcher, _) = makeSwitcher()
    #expect(switcher.defaultBrowser?.initial == "S")

    await switcher.switchDefault(to: firefox)
    #expect(switcher.defaultBrowser?.initial == "F")
  }
}

// MARK: - Private Methods

private extension BrowserSwitcherTests {
  func makeSwitcher() -> (BrowserSwitcher, SystemBrowsersMock) {
    let system = SystemBrowsersMock(browsers: [firefox, safari], defaultIdentifier: safari.id)
    return (BrowserSwitcher(catalog: system, reader: system, writer: system), system)
  }
}
