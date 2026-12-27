/// The system's record of whether the app opens at login.
@MainActor
public protocol LoginItem {
  var isEnabled: Bool { get }

  func enable() throws
  func disable() throws
}
