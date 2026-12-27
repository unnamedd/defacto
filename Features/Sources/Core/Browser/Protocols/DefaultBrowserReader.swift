/// Tells which browser is currently the system default.
@MainActor
public protocol DefaultBrowserReader {
  func defaultBrowserIdentifier() -> String?
}
