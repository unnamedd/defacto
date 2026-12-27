import Observation

/// Tells whether the app may answer the default browser dialog, and helps the user allow it.
@MainActor
@Observable
public final class AutomaticConfirmation {
  public private(set) var isAllowed: Bool

  private let permission: any DialogPermission

  public init(permission: any DialogPermission) {
    self.permission = permission
    isAllowed = permission.isGranted
  }

  public var dialogOwnerPath: String {
    permission.dialogOwnerPath
  }

  public func refresh() {
    let isGranted = permission.isGranted

    if isAllowed != isGranted {
      isAllowed = isGranted
    }
  }

  public func request() {
    permission.request()
  }

  public func openSettings() {
    permission.openSettings()
  }
}
