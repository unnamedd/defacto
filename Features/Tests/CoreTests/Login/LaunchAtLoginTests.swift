//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Testing

@MainActor
struct LaunchAtLoginTests {
  private let loginItem = LoginItemMock()

  @Test
  func `toggling turns it on, then off`() {
    let launchAtLogin = LaunchAtLogin(loginItem: loginItem)

    launchAtLogin.toggle()
    #expect(launchAtLogin.isEnabled)
    #expect(loginItem.isEnabled)

    launchAtLogin.toggle()
    #expect(launchAtLogin.isEnabled == false)
    #expect(loginItem.isEnabled == false)
  }

  @Test
  func `stays off when the system refuses`() {
    let launchAtLogin = LaunchAtLogin(loginItem: loginItem)
    loginItem.refusesChanges = true

    launchAtLogin.toggle()

    #expect(launchAtLogin.isEnabled == false)
  }

  @Test
  func `refresh picks up a change made in System Settings`() {
    let launchAtLogin = LaunchAtLogin(loginItem: loginItem)
    loginItem.isEnabled = true

    launchAtLogin.refresh()

    #expect(launchAtLogin.isEnabled)
  }
}
