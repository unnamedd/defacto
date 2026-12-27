//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation
@testable import Platform
import Testing

struct BrowserApplicationTests {
  private let applicationURL = URL(filePath: "/Applications/Firefox.app")

  @Test
  func `an app that declares web browsing is a browser`() {
    let application = BrowserApplication(
      applicationURL: applicationURL,
      bundleIdentifier: "org.mozilla.firefox",
      activityTypes: ["NSUserActivityTypeBrowsingWeb"],
    )

    #expect(application.browser?.name == "Firefox")
    #expect(application.browser?.id == "org.mozilla.firefox")
  }

  @Test
  func `an app that only opens web links is not a browser`() {
    let application = BrowserApplication(
      applicationURL: applicationURL,
      bundleIdentifier: "com.googlecode.iterm2",
      activityTypes: [],
    )

    #expect(application.browser == nil)
  }

  @Test
  func `a browser inside a hidden folder is not listed`() {
    let application = BrowserApplication(
      applicationURL: URL(filePath: "/Users/someone/.tool/Chromium.app"),
      bundleIdentifier: "org.chromium.Chromium",
      activityTypes: ["NSUserActivityTypeBrowsingWeb"],
    )

    #expect(application.browser == nil)
  }

  @Test
  func `keeps only the first copy of a browser`() {
    let first = Browser(identifier: "a", name: "First", applicationURL: applicationURL)
    let second = Browser(identifier: "a", name: "Second", applicationURL: applicationURL)

    #expect([first, second].uniqueByIdentifier() == [first])
  }

  @Test
  @MainActor
  func `finds Safari on a real Mac`() {
    #expect(WorkspaceBrowserCatalog().installedBrowsers().contains { $0.id == "com.apple.Safari" })
  }
}
