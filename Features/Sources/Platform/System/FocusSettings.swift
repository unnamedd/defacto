import AppKit

/// The Focus page in System Settings.
@MainActor
public struct FocusSettings {
  private static let link = "x-apple.systempreferences:com.apple.Focus-Settings.extension"

  public init() {}

  public func open() {
    if let url = URL(string: Self.link) {
      NSWorkspace.shared.open(url)
    }
  }
}
