import AppKit
import Core

/// Reads browser icons: the one the user chose in the browser if there is one, otherwise the one Finder shows.
public struct WorkspaceIconProvider: BrowserIconProvider {
  private let workspace: NSWorkspace
  private let chosenIcons = ChosenIconReader()

  public init(workspace: NSWorkspace = .shared) {
    self.workspace = workspace
  }

  public func icon(for browser: Browser) -> CGImage? {
    let icon = chosenIcons.icon(forApplicationAt: browser.applicationURL)
      ?? workspace.icon(forFile: browser.applicationURL.path(percentEncoded: false))

    return icon.largestImage
  }
}
