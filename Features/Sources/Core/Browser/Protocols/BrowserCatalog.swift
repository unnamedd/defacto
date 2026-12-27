/// Lists the browsers installed on this Mac.
@MainActor
public protocol BrowserCatalog {
  func installedBrowsers() -> [Browser]
}
