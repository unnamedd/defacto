/// Changes the system default browser.
@MainActor
public protocol DefaultBrowserWriter {
  /// Returns once the system has finished, including any confirmation it asks the user for.
  func setDefaultBrowser(_ browser: Browser) async throws
}
