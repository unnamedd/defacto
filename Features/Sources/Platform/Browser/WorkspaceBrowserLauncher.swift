//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core

/// Opens browsers through `NSWorkspace`. One that is already running comes to the front.
public struct WorkspaceBrowserLauncher: BrowserLauncher {

  // MARK: - Private Properties

  private let workspace: NSWorkspace

  // MARK: - Initializer

  public init(workspace: NSWorkspace = .shared) {
    self.workspace = workspace
  }

  // MARK: - Methods

  public func open(_ browser: Browser) {
    workspace.openApplication(at: browser.applicationURL, configuration: NSWorkspace.OpenConfiguration())
  }

  public func showInFinder(_ browser: Browser) {
    workspace.activateFileViewerSelecting([browser.applicationURL.inFinder])
  }
}
