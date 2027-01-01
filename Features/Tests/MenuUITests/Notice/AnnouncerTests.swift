//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core
import Foundation
@testable import MenuUI
import Notices
import Testing
import UpdateFlow

@MainActor
struct AnnouncerTests {

  // MARK: - Shown

  private final class Shown {
    var notices: [Notice] = []
  }

  // MARK: - Private Properties

  private let browser = Browser(identifier: "safari", name: "Safari", applicationURL: URL(filePath: "/Safari.app"))
  private let update = SoftwareUpdate()
  private let store = AnnouncedUpdateStoreMock()
  private let shown = Shown()
  private let presence: MenuBarPresence
  private let announcer: Announcer

  // MARK: - Initializer

  init() throws {
    let shown = shown
    let models = try BrowserPanel.ViewModel.mock(update: update).models
    presence = models.menuBarPresence
    announcer = Announcer(models: models, store: store, openPanel: {}, show: { shown.notices.append($0) })
  }

  // MARK: - Tests

  @Test
  func `tells about a new browser only while the icon is hidden`() {
    announcer.browserChanged(to: browser)
    #expect(shown.notices.isEmpty)

    presence.hide()
    announcer.browserChanged(to: browser)
    #expect(shown.notices.map(\.title) == ["Safari"])
    #expect(shown.notices.first?.detail.contains("Defacto") == true)
    #expect(shown.notices.first?.mark == nil)

    presence.isPanelOpen = true
    announcer.browserChanged(to: browser)
    #expect(shown.notices.count == 1)
  }

  @Test
  func `tells about every version until it was seen`() {
    update.show(.available(version: "2.0"))
    announcer.announceUpdate()
    announcer.announceUpdate()
    #expect(shown.notices.count == 2)

    shown.notices.last?.seen()
    announcer.announceUpdate()
    #expect(shown.notices.count == 2)

    update.show(.available(version: "3.0"))
    announcer.announceUpdate()
    #expect(shown.notices.count == 3)
  }

  @Test
  func `notices a new version by itself`() async throws {
    let observing = Task { await announcer.observeUpdates() }
    defer { observing.cancel() }
    try await Task.sleep(for: .milliseconds(50))
    update.show(.available(version: "2.0"))

    let deadline = ContinuousClock.now + .seconds(5)
    while shown.notices.isEmpty, ContinuousClock.now < deadline {
      try await Task.sleep(for: .milliseconds(20))
    }

    #expect(shown.notices.map(\.topic) == [.update])
  }

  @Test
  func `says nothing about an update that the open panel shows`() {
    presence.isPanelOpen = true
    update.show(.available(version: "2.0"))
    announcer.announceUpdate()

    #expect(shown.notices.isEmpty)
    #expect(store.announcedVersion == "2.0")
  }

  @Test(arguments: [UpdatePhase.checking, .upToDate, .downloading(progress: nil), .failed(message: "")])
  func `says nothing about the other steps of an update`(phase: UpdatePhase) {
    update.show(phase)
    announcer.announceUpdate()

    #expect(shown.notices.isEmpty)
  }
}
