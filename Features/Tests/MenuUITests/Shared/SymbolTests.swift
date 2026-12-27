//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
@testable import MenuUI
import Testing

struct SymbolTests {
  @Test(arguments: Symbol.allCases)
  func `macOS has every symbol`(symbol: Symbol) {
    #expect(NSImage(systemSymbolName: symbol.rawValue, accessibilityDescription: nil) != nil)
  }
}
