import AppKit
import Core

/// Reads and changes the default browser through `NSWorkspace`.
public struct WorkspaceDefaultBrowser: DefaultBrowserReader, DefaultBrowserWriter {
  private let workspace: NSWorkspace

  public init(workspace: NSWorkspace = .shared) {
    self.workspace = workspace
  }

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
