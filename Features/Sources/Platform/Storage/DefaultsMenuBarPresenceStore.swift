//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Foundation

public final class DefaultsMenuBarPresenceStore: MenuBarPresenceStore {
  private static let key = "hidesMenuBarIcon"

  private let defaults: UserDefaults

  public init(defaults: UserDefaults = .standard) {
    self.defaults = defaults
  }

  /// Saved the other way around, so that the icon is there until the user hides it.
  public var isInMenuBar: Bool {
    get { defaults.bool(forKey: Self.key) == false }
    set { defaults.set(newValue == false, forKey: Self.key) }
  }
}
