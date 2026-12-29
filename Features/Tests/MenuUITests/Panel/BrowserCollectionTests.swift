//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
@testable import MenuUI
import SwiftUI
import Testing

// MARK: - BrowserCollectionTests

@MainActor
struct BrowserCollectionTests {
  /// The menu bar panel offers no height at first. The browsers once disappeared because of that.
  @Test
  func `keeps its height when the panel offers none`() {
    let height = height(count: 5, offered: 0)

    #expect(height > 150)
    #expect(height == self.height(count: 5, offered: 1000))
  }

  @Test
  func `stops growing when there are many browsers`() {
    #expect(height(count: 40, offered: 0) == 420)
  }
}

// MARK: - Private Methods

private extension BrowserCollectionTests {
  func height(count: Int, offered: CGFloat) -> CGFloat {
    let items = (0 ..< count).map {
      BrowserItem(
        id: "\($0)",
        name: "\($0)",
        icon: { _ in nil },
        isDefault: false,
        isChosenByFocus: false,
        isHidden: false,
        select: {},
        open: {},
        showInFinder: {},
        hide: {},
        show: {},
      )
    }

    let view = BrowserCollection(items: items).frame(width: 282)
    return NSHostingController(rootView: view).sizeThatFits(in: CGSize(width: 282, height: offered)).height
  }
}
