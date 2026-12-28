//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
@testable import MenuUI
import Testing

@MainActor
struct WindowVisibilityTests {
  @Test(arguments: [true, false])
  func `reports a window only if it is already open`(isOpen: Bool) {
    let window = NSWindow(contentRect: CGRect(x: 0, y: 0, width: 10, height: 10), styleMask: .borderless, backing: .buffered, defer: false)
    window.isReleasedWhenClosed = false
    var reports: [Bool] = []
    let coordinator = WindowVisibilityCoordinator { reports.append($0) }

    if isOpen {
      window.orderFrontRegardless()
    }

    coordinator.observe(window)
    #expect(reports == (isOpen ? [true] : []))
    window.close()
  }
}
