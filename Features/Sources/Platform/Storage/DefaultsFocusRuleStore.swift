//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation

/// Keeps the active Focus rule in the user defaults.
public final class DefaultsFocusRuleStore: FocusRuleStore {
  private static let key = "activeFocusRule"

  private let defaults: UserDefaults

  public init(defaults: UserDefaults = .standard) {
    self.defaults = defaults
  }

  public var activeRule: FocusRule? {
    get {
      defaults.data(forKey: Self.key).flatMap { try? JSONDecoder().decode(FocusRule.self, from: $0) }
    }
    set {
      defaults.set(newValue.flatMap { try? JSONEncoder().encode($0) }, forKey: Self.key)
    }
  }
}
