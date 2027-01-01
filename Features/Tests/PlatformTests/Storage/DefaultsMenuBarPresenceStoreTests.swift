//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Foundation
@testable import Platform
import Testing

@MainActor
struct DefaultsMenuBarPresenceStoreTests {
  @Test
  func `shows the icon at first, and remembers the user’s choice`() throws {
    let suiteName = "com.tholanda.Defacto.DefaultsMenuBarPresenceStoreTests"
    let defaults = try #require(UserDefaults(suiteName: suiteName))
    defer { defaults.removePersistentDomain(forName: suiteName) }

    #expect(DefaultsMenuBarPresenceStore(defaults: defaults).isInMenuBar)

    DefaultsMenuBarPresenceStore(defaults: defaults).isInMenuBar = false
    #expect(DefaultsMenuBarPresenceStore(defaults: defaults).isInMenuBar == false)
  }
}
