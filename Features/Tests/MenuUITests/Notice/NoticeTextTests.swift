//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

@testable import MenuUI
import SwiftUI
import Testing

// MARK: - NoticeTextTests

@MainActor
struct NoticeTextTests {

  // MARK: - Tests

  @Test
  func `the moon doesn’t move the second line`() {
    let plain = size(isChosenByFocus: false)
    let withMoon = size(isChosenByFocus: true)

    #expect(withMoon.height == plain.height)
    #expect(withMoon.width > plain.width)
  }
}

// MARK: - Private Methods

private extension NoticeTextTests {
  func size(isChosenByFocus: Bool) -> CGSize {
    let notice = Notice(
      topic: .browser,
      picture: .artwork(Image(systemName: "globe")),
      title: "A browser with a longer name",
      isChosenByFocus: isChosenByFocus,
      detail: "Short",
      duration: .seconds(1),
    ) {}
    return NSHostingController(rootView: NoticeText(notice: notice)).sizeThatFits(in: .zero)
  }
}
