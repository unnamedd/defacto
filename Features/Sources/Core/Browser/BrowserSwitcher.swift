//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation
import Observation
import OSLog

/// Holds the installed browsers and switches the default one.
@MainActor
@Observable
public final class BrowserSwitcher {

  // MARK: - Properties

  public private(set) var browsers: [Browser] = []

  // MARK: - Private Properties

  private var defaultIdentifier: String?

  private let catalog: any BrowserCatalog
  private let reader: any DefaultBrowserReader
  private let writer: any DefaultBrowserWriter
  private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "Core", category: "BrowserSwitcher")

  // MARK: - Computed Properties

  public var defaultBrowser: Browser? {
    browsers.first(where: isDefault)
  }

  // MARK: - Initializer

  public init(
    catalog: any BrowserCatalog,
    reader: any DefaultBrowserReader,
    writer: any DefaultBrowserWriter,
  ) {
    self.catalog = catalog
    self.reader = reader
    self.writer = writer
    refresh()
  }

  // MARK: - Methods

  public func isDefault(_ browser: Browser) -> Bool {
    browser.id == defaultIdentifier
  }

  /// Reads the browsers and the default one from the system again.
  public func refresh() {
    let installedBrowsers = catalog.installedBrowsers()
    let currentIdentifier = reader.defaultBrowserIdentifier()

    if browsers != installedBrowsers {
      browsers = installedBrowsers
    }

    if defaultIdentifier != currentIdentifier {
      defaultIdentifier = currentIdentifier
    }
  }

  /// Does nothing when that browser is no longer installed. Returns the browser if it is the new default one.
  @discardableResult
  public func switchDefault(toBrowserWith identifier: String) async -> Browser? {
    refresh()

    guard let browser = browsers.first(where: { $0.id == identifier }), isDefault(browser) == false
    else {
      return nil
    }

    await switchDefault(to: browser)
    return isDefault(browser) ? browser : nil
  }

  /// Makes `browser` the default one. The user may decline, so the result is always read back from the system.
  public func switchDefault(to browser: Browser) async {
    guard isDefault(browser) == false
    else {
      return
    }

    do {
      try await writer.setDefaultBrowser(browser)
    }
    catch {
      logger.error("Default browser not changed: \(error.localizedDescription, privacy: .public)")
    }

    refresh()
  }
}
