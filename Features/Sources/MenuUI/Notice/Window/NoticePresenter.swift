//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import DesignSystem
import MenuBar
import SwiftUI

// MARK: - NoticePresenter

/// Shows one notice at a time in the top right corner, for as long as it takes to read it.
///
/// It knows nothing about what the notices say.
@MainActor
final class NoticePresenter {

  // MARK: - Properties

  private(set) var current: Notice?

  private(set) lazy var window = NoticeWindow(trackpad: trackpad)
  private(set) lazy var catcher = NoticeWindow.catcher(for: trackpad)

  // MARK: - Private Properties

  /// The distance to the menu bar and to the edge of the screen, the same as for the bubbles of macOS.
  private static let margin: CGFloat = 10

  /// The bubble has to be on its way before macOS can tell whether someone sees it.
  private static let glance = Duration.milliseconds(400)

  /// Fingers may rest for a while. This is only for the case that macOS never tells that they were lifted.
  private static let rest = Duration.seconds(1)
  private static let breath = Duration.milliseconds(200)

  /// How much of the bubble has to be off the screen before it leaves without the hand.
  private static let shareOutside: CGFloat = 0.7

  private let trackpad = TrackpadSwipe()
  private let motion: () -> CardMotion
  private lazy var host = makeHost()
  private var waiting: [Notice] = []
  private var isHovered = false

  /// Where the bubble is while nobody moves it.
  private var home: CGRect = .zero
  private var swipe: Swipe?
  private var lastPointer: CGFloat?
  private var closing: Task<Void, Never>?
  private var looking: Task<Void, Never>?
  private var next: Task<Void, Never>?
  private var resting: Task<Void, Never>?

  // MARK: - Initializer

  init(motion: @escaping () -> CardMotion = { .preferred }) {
    self.motion = motion
  }

  // MARK: - Methods

  func show(_ notice: Notice) {
    waiting.removeAll { $0.topic == notice.topic }

    if let current, current.topic != notice.topic {
      waiting.append(notice)
    }
    else {
      present(notice)
    }
  }

  /// Goes back up to where it came from.
  func close() {
    let motion = motion()
    let distance = CGVector(dx: 0, dy: motion.slide / 2)
    leave(by: distance, duration: motion.closingDuration, curve: motion.closingCurve)
  }

  /// Someone who puts the notice away has seen it, however quick they are.
  func dismiss() {
    current?.seen()
    close()
  }

  // MARK: - Swiping

  /// The bubble goes along with a pointer or with fingers, whose distance to the right is `delta`.
  func swipe(by delta: CGFloat) {
    guard current != nil
    else {
      return
    }

    closing?.cancel()

    let now = ProcessInfo.processInfo.systemUptime
    var swipe = swipe ?? Swipe(pointOfNoReturn: pointOfNoReturn, at: now)
    swipe.move(by: delta, at: now)
    self.swipe = swipe

    window.place(at: home.offsetBy(dx: swipe.offset, dy: 0))
    window.alphaValue = 1

    if swipe.isFarEnough {
      slideOut(after: swipe)
    }
  }

  func endSwipe() {
    guard let swipe, current != nil
    else {
      return
    }

    if swipe.isLeaving {
      slideOut(after: swipe)
    }
    else {
      forgetSwipe()
      settle()
    }
  }

  func fingersMoved(by delta: CGFloat) -> Bool {
    swipe(by: delta)
    resting?.cancel()

    if swipe != nil {
      keepCatching()
      resting = after(Self.rest) { $0.endSwipe() }
    }

    return current != nil
  }
}

// MARK: - Private Methods

private extension NoticePresenter {
  func present(_ notice: Notice) {
    current = notice
    forgetSwipe()
    host.rootView = NoticeBubble(notice: notice, actions: actions(for: notice))

    guard let frame
    else {
      return
    }

    home = frame

    if window.isVisible == false {
      window.alphaValue = 0
      window.setFrame(frame.offsetBy(dx: 0, dy: motion().slide), display: true)
    }

    window.orderFrontRegardless()
    settle()
    AccessibilityNotification.Announcement("\(notice.title), \(notice.detail)").post()
    look(at: notice)
  }

  func actions(for notice: Notice) -> NoticeActions {
    NoticeActions(
      click: { [weak self] in
        self?.dismiss()
        notice.action()
      },
      close: { [weak self] in self?.dismiss() },
      hover: { [weak self] in self?.hoverChanged($0) },
      drag: { [weak self] in self?.pointerMoved() },
      drop: { [weak self] in self?.endSwipe() },
    )
  }

  /// Moves the bubble to its place, and lets it leave later.
  func settle() {
    catcher.orderOut(nil)

    let motion = motion()
    window.move(to: home, alpha: 1, duration: motion.openingDuration, curve: motion.openingCurve) {}
    closeLater()
  }

  var pointOfNoReturn: CGFloat {
    Self.margin + Self.shareOutside * capsule.width
  }

  /// Where the bubble itself is, without the empty room around it.
  var capsule: CGRect {
    home.insetBy(dx: NoticeBubble.room, dy: NoticeBubble.room)
  }

  func keepCatching() {
    if catcher.isVisible == false {
      catcher.setFrame(capsule, display: true)
      catcher.order(.below, relativeTo: window.windowNumber)
    }
  }

  func forgetSwipe() {
    swipe = nil
    lastPointer = nil
    resting?.cancel()
  }

  /// Goes on until it is off the screen, as fast as the hand was.
  func slideOut(after swipe: Swipe) {
    current?.seen()

    let edge = capsule.maxX + Self.margin
    let distance = edge - window.frame.minX
    let exit = SwipeExit(distance: distance, speed: swipe.speed(at: ProcessInfo.processInfo.systemUptime))
    leave(by: CGVector(dx: motion().changesPlace ? distance : 0, dy: 0), duration: exit.duration, curve: exit.curve)
  }

  func leave(by distance: CGVector, duration: TimeInterval, curve: CAMediaTimingFunction) {
    closing?.cancel()
    looking?.cancel()
    forgetSwipe()
    current = nil

    let frame = window.frame.offsetBy(dx: distance.dx, dy: distance.dy)
    window.move(to: frame, alpha: 0, duration: duration, curve: curve) { [weak self] in
      self?.finishClosing()
    }
  }

  func pointerMoved() {
    let pointer = NSEvent.mouseLocation.x
    swipe(by: pointer - (lastPointer ?? pointer))
    lastPointer = pointer
  }

  var frame: CGRect? {
    NSScreen.main.map { screen in
      let size = host.sizeThatFits(in: .zero)
      let area = screen.visibleFrame.insetBy(dx: Self.margin, dy: Self.margin)
      // The window is larger than the capsule in it, because of its shadow and the close button.
      return CGRect(x: area.maxX - size.width, y: area.maxY - size.height, width: size.width, height: size.height)
        .offsetBy(dx: NoticeBubble.room, dy: NoticeBubble.room)
    }
  }

  func look(at notice: Notice) {
    looking?.cancel()
    looking = after(Self.glance) { presenter in
      if presenter.window.occlusionState.contains(.visible) {
        notice.seen()
      }
    }
  }

  /// Someone who points at the bubble or moves it is not done with it yet.
  func closeLater() {
    closing?.cancel()

    if let current, isHovered == false, swipe == nil {
      closing = after(current.duration) { $0.close() }
    }
  }

  func hoverChanged(_ isHovered: Bool) {
    self.isHovered = isHovered
    closeLater()
  }

  func finishClosing() {
    // Another notice may have come in the meantime.
    guard current == nil
    else {
      return
    }

    // The next bubble starts without the close button of this one.
    host.rootView = nil
    window.orderOut(nil)
    catcher.orderOut(nil)
    isHovered = false
    next = after(Self.breath) { $0.presentNext() }
  }

  func presentNext() {
    if current == nil, waiting.isEmpty == false {
      present(waiting.removeFirst())
    }
  }

  func after(_ delay: Duration, perform action: @escaping (NoticePresenter) -> Void) -> Task<Void, Never> {
    Task { [weak self] in
      try? await Task.sleep(for: delay)

      if let self, Task.isCancelled == false {
        action(self)
      }
    }
  }

  func makeHost() -> NSHostingController<NoticeBubble?> {
    let host = NSHostingController<NoticeBubble?>(rootView: nil)
    host.sizingOptions = []
    window.contentView = CardContainerView(content: host.view, cornerRadius: 0)
    trackpad.moved = { [weak self] in self?.fingersMoved(by: $0) ?? false }
    trackpad.lifted = { [weak self] in self?.endSwipe() }
    return host
  }
}
