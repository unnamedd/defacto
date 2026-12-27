import AppKit
import Core

/// Finds the installed browsers through `NSWorkspace`.
public struct WorkspaceBrowserCatalog: BrowserCatalog {
  private let workspace: NSWorkspace

  public init(workspace: NSWorkspace = .shared) {
    self.workspace = workspace
  }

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
