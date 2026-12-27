//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

// MARK: - LoginItemMock

@MainActor
final class LoginItemMock: LoginItem {
  struct Refused: Error {}

  var isEnabled = false
  var refusesChanges = false

  func enable() throws {
    try change(to: true)
  }

  func disable() throws {
    try change(to: false)
  }
}

// MARK: - Private Methods

private extension LoginItemMock {
  func change(to isEnabled: Bool) throws {
    if refusesChanges {
      throw Refused()
    }

    self.isEnabled = isEnabled
  }
}
