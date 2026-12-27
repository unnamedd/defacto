//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import ServiceManagement

/// Registers the running app as a login item.
public struct MainAppLoginItem: LoginItem {

  // MARK: - Private Properties

  private let service = SMAppService.mainApp

  // MARK: - Computed Properties

  public var isEnabled: Bool {
    service.status == .enabled
  }

  // MARK: - Initializer

  public init() {}

  // MARK: - Methods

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
