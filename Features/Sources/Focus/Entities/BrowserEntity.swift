//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppIntents
import Core

// MARK: - BrowserEntity

/// A browser as shown in the Focus settings.
public struct BrowserEntity: AppEntity {
  public static let typeDisplayRepresentation: TypeDisplayRepresentation = "Browser"
  public static let defaultQuery = BrowserEntityQuery()

  public let id: String
  let name: String

  public var displayRepresentation: DisplayRepresentation {
    DisplayRepresentation(title: "\(name)")
  }
}

extension BrowserEntity {
  init(_ browser: Browser) {
    self.init(id: browser.id, name: browser.name)
  }
}
