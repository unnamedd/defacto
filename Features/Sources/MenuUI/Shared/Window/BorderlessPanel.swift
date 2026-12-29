//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

/// A window that only shows its content, and leaves the app that the user works in active.
class BorderlessPanel: NSPanel {
  init(level: NSWindow.Level = .normal, collectionBehavior: NSWindow.CollectionBehavior) {
    super.init(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: true)
    isOpaque = false
    backgroundColor = .clear
    hasShadow = true
    isReleasedWhenClosed = false
    hidesOnDeactivate = false
    animationBehavior = .none
    self.level = level
    self.collectionBehavior = collectionBehavior
  }
}
