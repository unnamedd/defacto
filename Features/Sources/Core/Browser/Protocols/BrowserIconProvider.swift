import CoreGraphics

/// Supplies the icon of a browser.
@MainActor
public protocol BrowserIconProvider {
  func icon(for browser: Browser) -> CGImage?
}
