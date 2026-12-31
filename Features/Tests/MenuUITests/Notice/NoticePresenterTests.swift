//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import DesignSystem
@testable import MenuUI
import SwiftUI
import Testing

// MARK: - NoticePresenterTests

@MainActor
struct NoticePresenterTests {

  // MARK: - Private Properties

  private let presenter = NoticePresenter { .reduced }

  // MARK: - Tests

  @Test
  func `news about the same thing takes the place of the old one`() {
    presenter.show(notice(.browser, "Safari"))
    presenter.show(notice(.browser, "Firefox"))

    #expect(presenter.current?.title == "Firefox")
    #expect(presenter.window.isVisible)
    #expect(presenter.window.canBecomeKey == false)
  }

  @Test
  func `sits close to the menu bar and to the edge of the screen`() async throws {
    let area = try #require(NSScreen.main).visibleFrame
    presenter.show(notice(.browser, "Safari", duration: .seconds(5)))
    try await settle { presenter.window.alphaValue == 1 }

    let capsule = presenter.window.frame.insetBy(dx: NoticeBubble.room, dy: NoticeBubble.room)
    #expect(area.maxY - capsule.maxY == 10)
    #expect(area.maxX - capsule.maxX == 10)
    presenter.close()
  }

  @Test
  func `anything else waits its turn, and then the bubble leaves`() async throws {
    presenter.show(notice(.browser, "Safari"))
    presenter.show(notice(.update, "2.0"))
    #expect(presenter.current?.title == "Safari")

    try await settle { presenter.current?.title == "2.0" }
    #expect(presenter.current?.title == "2.0")

    try await settle { presenter.window.isVisible == false }
    #expect(presenter.current == nil)
    #expect(presenter.window.isVisible == false)
  }

  @Test
  func `follows the pointer, and comes back or leaves`() async throws {
    presenter.show(notice(.browser, "Safari", duration: .seconds(1)))
    let home = presenter.window.frame

    presenter.swipe(by: 8)
    #expect(presenter.window.frame.minX == home.minX + 8)
    // Longer than the notice would stay without the hand on it.
    try await Task.sleep(for: .milliseconds(1300))
    #expect(presenter.current != nil)

    presenter.endSwipe()
    try await settle { presenter.window.frame.minX == home.minX }
    #expect(presenter.window.frame.minX == home.minX)

    presenter.show(notice(.browser, "Safari"))
    presenter.swipe(by: 40)
    presenter.endSwipe()
    #expect(presenter.current == nil)
  }

  @Test
  func `counts as seen when it is put away at once`() {
    var seen = 0
    var update = notice(.update, "2.0")
    update.seen = { seen += 1 }

    presenter.show(update)
    presenter.dismiss()
    #expect(seen == 1)

    presenter.show(update)
    presenter.swipe(by: 40)
    presenter.endSwipe()
    #expect(seen == 2)
  }

  @Test
  func `grows with a long name, but not forever`() {
    let widths = ["Safari", "Firefox Developer Edition", String(repeating: "Long Browser Name ", count: 20)].map {
      let presenter = NoticePresenter { .reduced }
      presenter.show(notice(.browser, $0))
      return presenter.window.frame.width - 2 * NoticeBubble.room
    }

    #expect(widths[0] < widths[1])
    #expect(widths[1] < widths[2])
    #expect(widths[2] <= 310)
  }

  @Test
  func `the hand decides until most of the bubble is off the screen`() {
    presenter.show(notice(.browser, "Safari", duration: .seconds(5)))
    let width = presenter.window.frame.width - 2 * NoticeBubble.room

    #expect(presenter.fingersMoved(by: 10 + width * 0.65))
    #expect(presenter.current != nil)
    #expect(presenter.window.alphaValue == 1)
    // It is where the bubble was, for a pointer that is still there.
    #expect(presenter.catcher.isVisible)
    #expect(presenter.catcher.frame.width == width)

    #expect(presenter.fingersMoved(by: width * 0.1) == false)
    #expect(presenter.current == nil)
  }

  @Test
  func `leaves also when nobody tells that the fingers were lifted`() async throws {
    presenter.show(notice(.browser, "Safari"))
    #expect(presenter.fingersMoved(by: 20))

    try await settle { presenter.window.isVisible == false }
    #expect(presenter.current == nil)
    #expect(presenter.window.isVisible == false)
    #expect(presenter.catcher.isVisible == false)
  }
}

// MARK: - Private Methods

private extension NoticePresenterTests {
  func notice(_ topic: NoticeTopic, _ title: String, duration: Duration = .milliseconds(200)) -> Notice {
    Notice(
      topic: topic,
      picture: .artwork(Image(symbol: .globe)),
      title: title,
      detail: "",
      duration: duration,
    ) {}
  }

  func settle(until isDone: () -> Bool) async throws {
    let deadline = ContinuousClock.now + .seconds(5)

    while isDone() == false, ContinuousClock.now < deadline {
      try await Task.sleep(for: .milliseconds(20))
    }
  }
}
