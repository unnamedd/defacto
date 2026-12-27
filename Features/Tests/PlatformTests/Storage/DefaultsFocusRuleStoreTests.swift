//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
@testable import Platform
import Testing

@MainActor
struct DefaultsFocusRuleStoreTests {
  @Test
  func `remembers a rule and forgets it`() throws {
    let suiteName = "com.tholanda.Defacto.DefaultsFocusRuleStoreTests"
    let defaults = try #require(UserDefaults(suiteName: suiteName))
    defer { defaults.removePersistentDomain(forName: suiteName) }

    let rule = FocusRule(duringIdentifier: "crest", outsideIdentifier: "helium")
    DefaultsFocusRuleStore(defaults: defaults).activeRule = rule
    #expect(DefaultsFocusRuleStore(defaults: defaults).activeRule == rule)

    DefaultsFocusRuleStore(defaults: defaults).activeRule = nil
    #expect(DefaultsFocusRuleStore(defaults: defaults).activeRule == nil)
  }
}
