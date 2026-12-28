//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
@testable import Platform
import Testing

@MainActor
struct DefaultsHiddenBrowsersStoreTests {
  @Test
  func `hides nothing at first, and remembers the user’s choice`() throws {
    let suiteName = "com.tholanda.Defacto.DefaultsHiddenBrowsersStoreTests"
    let defaults = try #require(UserDefaults(suiteName: suiteName))
    defer { defaults.removePersistentDomain(forName: suiteName) }

    #expect(DefaultsHiddenBrowsersStore(defaults: defaults).hiddenIdentifiers.isEmpty)

    DefaultsHiddenBrowsersStore(defaults: defaults).hiddenIdentifiers = ["org.mozilla.firefox", "com.apple.Safari"]
    #expect(DefaultsHiddenBrowsersStore(defaults: defaults).hiddenIdentifiers == ["org.mozilla.firefox", "com.apple.Safari"])
  }
}
