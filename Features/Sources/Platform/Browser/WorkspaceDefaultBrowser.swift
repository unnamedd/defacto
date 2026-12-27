//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core

/// Reads and changes the default browser through `NSWorkspace`.
public struct WorkspaceDefaultBrowser: DefaultBrowserReader, DefaultBrowserWriter {

  // MARK: - Private Properties

  private let workspace: NSWorkspace

  // MARK: - Initializer

  public init(workspace: NSWorkspace = .shared) {
    self.workspace = workspace
  }

  // MARK: - Methods

  public func defaultBrowserIdentifier() -> String? {
    URL(string: "https://example.com")
      .flatMap(workspace.urlForApplication(toOpen:))
      .flatMap(Bundle.init(url:))?
      .bundleIdentifier
  }

  /// macOS treats `http` as the default browser setting, and asks the user to confirm the change.
  public func setDefaultBrowser(_ browser: Browser) async throws {
    try await workspace.setDefaultApplication(at: browser.applicationURL, toOpenURLsWithScheme: "http")
  }
}
