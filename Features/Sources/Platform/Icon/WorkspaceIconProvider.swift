//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core

/// Reads browser icons: the one the user chose in the browser if there is one, otherwise the one Finder shows.
public struct WorkspaceIconProvider: BrowserIconProvider {

  // MARK: - Private Properties

  private let workspace: NSWorkspace
  private let chosenIcons = ChosenIconReader()

  // MARK: - Initializer

  public init(workspace: NSWorkspace = .shared) {
    self.workspace = workspace
  }

  // MARK: - Methods

  public func icon(for browser: Browser, pixels: Int) -> CGImage? {
    let icon = chosenIcons.icon(forApplicationAt: browser.applicationURL)
      ?? workspace.icon(forFile: browser.applicationURL.path(percentEncoded: false))

    return icon.drawn(pixels: pixels)
  }
}
