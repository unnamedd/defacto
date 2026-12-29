//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
@testable import MenuUI
import SwiftUI
import Testing

// MARK: - CardStub

private struct CardStub: View {
  var body: some View {
    Color.red.frame(width: 100, height: 40)
  }
}

// MARK: - Size

@MainActor
@Observable
private final class Size {
  var width: CGFloat = 0
  var height: CGFloat = 40
}

// MARK: - GrowingStub

private struct GrowingStub: View {
  let size: Size

  var body: some View {
    Color.red.frame(width: size.width, height: size.height)
  }
}

// MARK: - AttachedCardPresenterTests

@MainActor
struct AttachedCardPresenterTests {

  // MARK: - Private Properties

  private let presenter = AttachedCardPresenter(content: CardStub(), gap: 8) { .full }
  private let panel = NSWindow(
    contentRect: CGRect(x: 200, y: 400, width: 100, height: 200),
    styleMask: .borderless,
    backing: .buffered,
    defer: false,
  )

  // MARK: - Initializer

  init() {
    panel.isReleasedWhenClosed = false
    panel.orderFront(nil)
    presenter.attach(to: panel)
    presenter.show(CardStub(), isPresented: true)
  }

  // MARK: - Tests

  @Test
  func `sits below the panel and follows its height`() async throws {
    try await settle { presenter.window.frame.maxY == panel.frame.minY - 8 }
    #expect(presenter.window.frame.maxY == panel.frame.minY - 8)
    #expect(presenter.window.frame.midX == panel.frame.midX)

    panel.setFrame(CGRect(x: 200, y: 300, width: 100, height: 300), display: false)
    #expect(presenter.window.frame.maxY == 292)
    panel.close()
  }

  @Test(arguments: [false, true])
  func `stays centered when its content grows by itself`(reducesMotion: Bool) async throws {
    let size = Size()
    let presenter = AttachedCardPresenter(content: GrowingStub(size: size), gap: 8) {
      reducesMotion ? .reduced : .full
    }
    presenter.attach(to: panel)
    presenter.show(GrowingStub(size: size), isPresented: true)

    size.width = 300
    size.height = 90
    try await settle { presenter.window.frame.size == CGSize(width: 300, height: 90) }

    #expect(presenter.window.frame.size == CGSize(width: 300, height: 90))
    #expect(presenter.window.frame.midX == panel.frame.midX)
    #expect(presenter.window.frame.maxY == panel.frame.minY - 8)
    presenter.detach()
    panel.close()
  }

  @Test
  func `closes with the panel and comes back with it`() {
    panel.orderOut(nil)
    #expect(presenter.window.isVisible == false)

    panel.orderFront(nil)
    NotificationCenter.default.post(name: NSWindow.didBecomeKeyNotification, object: panel)
    #expect(presenter.window.isVisible)
    panel.close()
  }

  @Test
  func `disappears when there is nothing to show`() async throws {
    try await settle { presenter.window.frame.maxY == panel.frame.minY - 8 }
    presenter.show(CardStub(), isPresented: false)
    try await settle { presenter.window.isVisible == false }

    #expect(presenter.window.isVisible == false)
    panel.close()
  }

  @Test
  func `stays away when its content changes after the panel closed`() async throws {
    try await settle { presenter.window.frame.maxY == panel.frame.minY - 8 }
    panel.orderOut(nil)
    presenter.show(CardStub(), isPresented: true)
    try await settle { presenter.window.isVisible == false }

    #expect(presenter.window.isVisible == false)
    panel.close()
  }

  @Test(arguments: [false, true])
  func `a card that stays open takes the place of the panel until it is back`(reducesMotion: Bool) async throws {
    let presenter = AttachedCardPresenter(content: CardStub(), gap: 8) { reducesMotion ? .reduced : .full }
    presenter.attach(to: panel)
    presenter.show(CardStub(), isPresented: true, staysOpen: true)
    try await settle { presenter.window.frame.maxY == panel.frame.minY - 8 }
    #expect(presenter.window.frame.maxY == panel.frame.minY - 8)

    panel.orderOut(nil)
    panelChanged()
    try await settle { presenter.window.frame.maxY == panel.frame.maxY }
    #expect(presenter.window.isVisible)
    #expect(presenter.window.frame.maxY == panel.frame.maxY)

    panel.orderFront(nil)
    panelChanged()
    try await settle { presenter.window.frame.maxY == panel.frame.minY - 8 }
    #expect(presenter.window.frame.maxY == panel.frame.minY - 8)

    presenter.show(CardStub(), isPresented: false)
    try await settle { presenter.window.isVisible == false }
    #expect(presenter.window.isVisible == false)
    presenter.detach()
    panel.close()
  }

  @Test
  func `a card that stays open does not appear below a panel that was closed all along`() {
    panel.orderOut(nil)
    let presenter = AttachedCardPresenter(content: CardStub(), gap: 8) { .full }
    presenter.attach(to: panel)
    presenter.show(CardStub(), isPresented: true, staysOpen: true)

    #expect(presenter.window.isVisible == false)
    presenter.detach()
    panel.close()
  }

  @Test
  func `slides out from under the panel`() async throws {
    #expect(presenter.window.alphaValue < 1)
    #expect(presenter.window.frame.maxY > panel.frame.minY - 8)

    try await settle { presenter.window.alphaValue == 1 && presenter.window.frame.maxY == panel.frame.minY - 8 }
    #expect(presenter.window.alphaValue == 1)
    #expect(presenter.window.frame.maxY == panel.frame.minY - 8)
    panel.close()
  }

  @Test(arguments: [false, true])
  func `follows the panel when it moves while the card opens`(reducesMotion: Bool) async throws {
    let presenter = AttachedCardPresenter(content: CardStub(), gap: 8) { reducesMotion ? .reduced : .full }
    presenter.attach(to: panel)
    presenter.show(CardStub(), isPresented: true)
    try await Task.sleep(for: .milliseconds(50))

    panel.setFrame(CGRect(x: 260, y: 300, width: 100, height: 300), display: false)
    try await settle { presenter.window.alphaValue == 1 && presenter.window.frame.maxY == 292 }

    #expect(presenter.window.frame.maxY == 292)
    #expect(presenter.window.frame.midX == panel.frame.midX)
    #expect(presenter.window.alphaValue == 1)
    presenter.detach()
    panel.close()
  }

  @Test
  func `stays when it is opened again while it closes`() async throws {
    try await settle { presenter.window.frame.maxY == panel.frame.minY - 8 }
    presenter.show(CardStub(), isPresented: false)
    presenter.show(CardStub(), isPresented: true)
    try await settle { presenter.window.alphaValue == 1 && presenter.window.frame.maxY == panel.frame.minY - 8 }

    #expect(presenter.window.isVisible)
    #expect(presenter.window.alphaValue == 1)
    #expect(presenter.window.frame.maxY == panel.frame.minY - 8)
    panel.close()
  }

  @Test
  func `never takes the focus from the panel`() {
    #expect(presenter.window.canBecomeKey == false)
    panel.close()
  }
}

// MARK: - Private Methods

private extension AttachedCardPresenterTests {
  func panelChanged() {
    NotificationCenter.default.post(name: NSWindow.didChangeOcclusionStateNotification, object: panel)
  }

  /// Waits longer than any of the card's movements, and then until it is where it belongs: a busy machine, such as
  /// GitHub's, needs more time.
  func settle(until isDone: () -> Bool) async throws {
    try await Task.sleep(for: .milliseconds(600))
    let deadline = ContinuousClock.now + .seconds(5)

    while isDone() == false, ContinuousClock.now < deadline {
      try await Task.sleep(for: .milliseconds(50))
    }
  }
}
