//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import DesignSystem
@testable import MenuUI
import Testing

struct SymbolTests {
  @Test(arguments: Symbol.own)
  func `macOS has every symbol`(symbol: Symbol) {
    #expect(NSImage(systemSymbolName: symbol.name, accessibilityDescription: nil) != nil)
  }
}
