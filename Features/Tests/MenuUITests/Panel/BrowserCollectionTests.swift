import AppKit
@testable import MenuUI
import SwiftUI
import Testing

@MainActor
struct BrowserCollectionTests {
  private func height(count: Int, layout: BrowserLayout, offered: CGFloat) -> CGFloat {
    let items = (0 ..< count).map { BrowserItem(identifier: "\($0)", name: "\($0)", icon: nil, isDefault: false) {} }
    let view = BrowserCollection(items: items, layout: layout).frame(width: 282)
    return NSHostingController(rootView: view).sizeThatFits(in: CGSize(width: 282, height: offered)).height
  }

  /// The menu bar panel offers no height at first. The browsers once disappeared because of that.
  @Test(arguments: BrowserLayout.allCases)
  func `keeps its height when the panel offers none`(layout: BrowserLayout) {
    let height = height(count: 5, layout: layout, offered: 0)

    #expect(height > 150)
    #expect(height == self.height(count: 5, layout: layout, offered: 1000))
  }

  @Test(arguments: BrowserLayout.allCases)
  func `stops growing when there are many browsers`(layout: BrowserLayout) {
    #expect(height(count: 40, layout: layout, offered: 0) == 420)
  }
}
