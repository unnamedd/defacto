//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
@testable import Platform
import Testing

@MainActor
struct DefaultsAnnouncedUpdateStoreTests {
  @Test
  func `remembers the version`() throws {
    let suiteName = "com.tholanda.Defacto.DefaultsAnnouncedUpdateStoreTests"
    let defaults = try #require(UserDefaults(suiteName: suiteName))
    defer { defaults.removePersistentDomain(forName: suiteName) }

    #expect(DefaultsAnnouncedUpdateStore(defaults: defaults).announcedVersion == nil)

    DefaultsAnnouncedUpdateStore(defaults: defaults).announcedVersion = "2.0"
    #expect(DefaultsAnnouncedUpdateStore(defaults: defaults).announcedVersion == "2.0")
  }
}
