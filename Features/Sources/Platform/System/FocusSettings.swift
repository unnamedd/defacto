//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

/// The Focus page in System Settings.
@MainActor
public struct FocusSettings {

  // MARK: - Private Properties

  private static let link = "x-apple.systempreferences:com.apple.Focus-Settings.extension"

  // MARK: - Initializer

  public init() {}

  // MARK: - Methods

  public func open() {
    if let url = URL(string: Self.link) {
      NSWorkspace.shared.open(url)
    }
  }
}
