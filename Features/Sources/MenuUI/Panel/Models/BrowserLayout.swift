//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// The ways to show the browsers.
enum BrowserLayout: String, CaseIterable {
  case grid
  case list

  static let storageKey = "browserLayout"

  /// How many browsers fit before the panel scrolls.
  var visibleLimit: Int {
    switch self {
    case .grid: 12
    case .list: 10
    }
  }

  var title: LocalizedStringKey {
    switch self {
    case .grid: "Grid"
    case .list: "List"
    }
  }

  var symbol: Symbol {
    switch self {
    case .grid: .grid
    case .list: .list
    }
  }
}
