//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
@testable import MenuUI
import SwiftUI
import Testing

@MainActor
struct SmoothHeightTests {
  @Test
  func `takes every step of an animation, but only once there is a height`() {
    var frame = AnimatedHeight(height: 100)
    frame.animatableData = 150
    #expect(frame.height == 150)

    var unmeasured = AnimatedHeight(height: nil)
    unmeasured.animatableData = 150
    #expect(unmeasured.height == nil)
  }

  @Test
  func `has the height of its content at once`() {
    let view = Color.red.frame(width: 100, height: 40).smoothHeight()

    #expect(NSHostingController(rootView: view).sizeThatFits(in: .zero).height == 40)
  }
}
