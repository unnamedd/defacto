//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
@testable import MenuUI
import Testing

/// One at a time, because the windows would take the focus from each other.
@Suite(.serialized)
@MainActor
struct HangingPanelWindowTests {

  // MARK: - Private Properties

  private let window = HangingPanelWindow()

  // MARK: - Initializer

  init() {
    window.open(at: CGRect(x: 200, y: 200, width: 100, height: 100))
  }

  // MARK: - Tests

  @Test
  func `closes when it loses the focus`() {
    #expect(window.isVisible)

    window.resignKey()
    #expect(window.isVisible == false)
  }

  @Test
  func `closes with Escape`() {
    window.cancelOperation(nil)
    #expect(window.isVisible == false)
  }
}
