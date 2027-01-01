//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Foundation

public final class DefaultsQuitConfirmationStore: QuitConfirmationStore {
  private static let key = "skipsQuitConfirmation"

  private let defaults: UserDefaults

  public init(defaults: UserDefaults = .standard) {
    self.defaults = defaults
  }

  /// Saved the other way around, so that the app asks until the user says otherwise.
  public var isQuitConfirmationNeeded: Bool {
    get { defaults.bool(forKey: Self.key) == false }
    set { defaults.set(newValue == false, forKey: Self.key) }
  }
}
