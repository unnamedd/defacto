import Core
import ServiceManagement

/// Registers the running app as a login item.
public struct MainAppLoginItem: LoginItem {
  private let service = SMAppService.mainApp

  public init() {}

  public var isEnabled: Bool {
    service.status == .enabled
  }

  /// If the user turned the app off in System Settings, only they can turn it on again, so this opens that page.
  public func enable() throws {
    guard service.status != .requiresApproval
    else {
      SMAppService.openSystemSettingsLoginItems()
      return
    }

    try service.register()
  }

  public func disable() throws {
    try service.unregister()
  }
}
