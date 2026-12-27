//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core

/// Finds the installed browsers through `NSWorkspace`.
public struct WorkspaceBrowserCatalog: BrowserCatalog {

  // MARK: - Private Properties

  private let workspace: NSWorkspace

  // MARK: - Initializer

  public init(workspace: NSWorkspace = .shared) {
    self.workspace = workspace
  }

  // MARK: - Methods

  public func installedBrowsers() -> [Browser] {
    guard let link = URL(string: "https://example.com")
    else {
      return []
    }

    return workspace.urlsForApplications(toOpen: link)
      .compactMap { BrowserApplication(applicationURL: $0).browser }
      .uniqueByIdentifier()
      .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
  }
}
