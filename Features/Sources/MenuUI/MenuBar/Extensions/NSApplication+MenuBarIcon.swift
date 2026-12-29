//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

extension NSApplication {
  /// The window of the app’s icon, once macOS has put it in the menu bar. Before that, it is there without a size.
  var menuBarIconWindow: NSWindow? {
    windows.first { $0.frame.isEmpty == false && $0.isAtTopOfScreen && $0.contentView?.containsStatusBarButton == true }
  }
}

// MARK: - Private Methods

private extension NSWindow {
  var isAtTopOfScreen: Bool {
    screen.map { abs($0.frame.maxY - frame.maxY) < 1 } ?? false
  }
}

private extension NSView {
  var containsStatusBarButton: Bool {
    self is NSStatusBarButton || subviews.contains(where: \.containsStatusBarButton)
  }
}
