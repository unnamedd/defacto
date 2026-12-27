//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

/// A pretend system that holds browsers and a default one.
@MainActor
final class SystemBrowsersMock: BrowserCatalog, DefaultBrowserReader, DefaultBrowserWriter {
  struct Declined: Error {}

  var browsers: [Browser]
  var defaultIdentifier: String?
  var declinesChanges = false
  private(set) var writes: [String] = []

  init(browsers: [Browser], defaultIdentifier: String?) {
    self.browsers = browsers
    self.defaultIdentifier = defaultIdentifier
  }

  func installedBrowsers() -> [Browser] {
    browsers
  }

  func defaultBrowserIdentifier() -> String? {
    defaultIdentifier
  }

  func setDefaultBrowser(_ browser: Browser) async throws {
    writes.append(browser.id)

    if declinesChanges {
      throw Declined()
    }

    defaultIdentifier = browser.id
  }
}
