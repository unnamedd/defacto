//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation

public final class DefaultsAnnouncedUpdateStore: AnnouncedUpdateStore {
  private static let key = "announcedVersion"

  private let defaults: UserDefaults

  public init(defaults: UserDefaults = .standard) {
    self.defaults = defaults
  }

  public var announcedVersion: String? {
    get { defaults.string(forKey: Self.key) }
    set { defaults.set(newValue, forKey: Self.key) }
  }
}
