//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Foundation
@testable import Platform
import Testing

@MainActor
struct DefaultsQuitConfirmationStoreTests {
  @Test
  func `asks at first, and remembers the user’s choice`() throws {
    let suiteName = "com.tholanda.Defacto.DefaultsQuitConfirmationStoreTests"
    let defaults = try #require(UserDefaults(suiteName: suiteName))
    defer { defaults.removePersistentDomain(forName: suiteName) }

    #expect(DefaultsQuitConfirmationStore(defaults: defaults).isQuitConfirmationNeeded)

    DefaultsQuitConfirmationStore(defaults: defaults).isQuitConfirmationNeeded = false
    #expect(DefaultsQuitConfirmationStore(defaults: defaults).isQuitConfirmationNeeded == false)
  }
}
