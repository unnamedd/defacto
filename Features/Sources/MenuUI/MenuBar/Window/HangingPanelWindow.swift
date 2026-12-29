//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

/// A panel that closes like the one of a menu bar icon: with a click anywhere else, with Escape, and when it loses the
/// focus.
final class HangingPanelWindow: NSPanel {

  // MARK: - Private Properties

  /// A click on another menu bar icon doesn’t take the focus away, so the panel has to look out for it.
  private var clicksElsewhere: Any?

  // MARK: - Computed Properties

  override var canBecomeKey: Bool {
    true
  }

  // MARK: - Initializer

  init() {
    super.init(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: true)
    isOpaque = false
    backgroundColor = .clear
    hasShadow = true
    isReleasedWhenClosed = false
    hidesOnDeactivate = false
    animationBehavior = .none
    level = .popUpMenu
    collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
  }

  // MARK: - Methods

  /// Nothing in the panel gets the keyboard at first. Otherwise there would be a frame around the first browser.
  func open(at frame: CGRect) {
    setFrame(frame, display: true)
    makeKeyAndOrderFront(nil)
    makeFirstResponder(nil)

    if clicksElsewhere == nil {
      clicksElsewhere = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown]) { [weak self] _ in
        self?.orderOut(nil)
      }
    }
  }

  override func orderOut(_ sender: Any?) {
    if let clicksElsewhere {
      NSEvent.removeMonitor(clicksElsewhere)
      self.clicksElsewhere = nil
    }

    super.orderOut(sender)
  }

  override func resignKey() {
    super.resignKey()
    orderOut(nil)
  }

  override func cancelOperation(_ sender: Any?) {
    orderOut(sender)
  }
}
