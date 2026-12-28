//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core
@testable import MenuUI
import Testing

@MainActor
struct UpdateVisibilityTests {

  // MARK: - Private Properties

  private let update = SoftwareUpdate()
  private let panel: BrowserPanel.ViewModel

  // MARK: - Initializer

  init() throws {
    let update = update
    panel = try .mock(
      update: update,
      actions: PanelActions(checkForUpdates: { update.show(.checking) }, openFocusSettings: {}, quit: {}),
    )
    panel.toggleUpdate()
  }

  // MARK: - Tests

  @Test
  func `a result goes away when the user opens another card`() {
    #expect(panel.card == .update)
    update.show(.upToDate)
    #expect(panel.card == .update)

    panel.toggle(.settings)
    #expect(panel.card == .settings)

    panel.toggle(.settings)
    #expect(panel.card == nil)
  }

  @Test
  func `a result goes away when the panel closes`() {
    update.show(.failed(message: "No connection"))
    panel.panelChanged(isVisible: false)
    #expect(panel.card == nil)
  }

  @Test(arguments: [UpdatePhase.checking, .upToDate, .failed(message: "No connection")])
  func `a click in the panel puts a check and its result away`(phase: UpdatePhase) {
    update.show(phase)
    panel.panelClicked()
    #expect(panel.card == nil)
  }

  @Test
  func `a second click puts a result away, and a third one checks again`() {
    update.show(.upToDate)
    panel.toggleUpdate()
    #expect(panel.card == nil)

    panel.toggleUpdate()
    #expect(update.phase == .checking)
    #expect(panel.card == .update)
  }

  @Test
  func `a check the user left says nothing if there is no update`() {
    panel.panelChanged(isVisible: false)
    #expect(panel.card == nil)

    update.show(.upToDate)
    #expect(panel.card == nil)
    #expect(update.phase == .idle)
  }

  @Test(arguments: [UpdatePhase.available(version: "2.0"), .downloading(progress: 0.4), .installing])
  func `an update that is not over waits for the user`(phase: UpdatePhase) {
    update.show(phase)
    panel.toggle(.settings)
    panel.toggle(.settings)
    panel.panelClicked()
    panel.panelChanged(isVisible: false)

    #expect(panel.card == .update)
  }

  @Test
  func `notices when a window opens and closes`() {
    var changes: [Bool] = []
    let window = NSWindow(contentRect: .zero, styleMask: .borderless, backing: .buffered, defer: false)
    window.isReleasedWhenClosed = false
    let coordinator = WindowVisibilityCoordinator { changes.append($0) }
    let occlusionChanged = Notification(name: NSWindow.didChangeOcclusionStateNotification, object: window)
    coordinator.observe(window)

    window.orderFront(nil)
    NotificationCenter.default.post(occlusionChanged)
    NotificationCenter.default.post(occlusionChanged)
    #expect(changes == [true])

    window.orderOut(nil)
    NotificationCenter.default.post(occlusionChanged)
    #expect(changes == [true, false])

    coordinator.observe(nil)
    window.orderFront(nil)
    NotificationCenter.default.post(occlusionChanged)
    #expect(changes == [true, false])
    window.close()
  }
}
