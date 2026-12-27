//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Observation

/// Tells whether the app may answer the default browser dialog, and helps the user allow it.
@MainActor
@Observable
public final class AutomaticConfirmation {

  // MARK: - Properties

  public private(set) var isAllowed: Bool

  // MARK: - Private Properties

  private let permission: any DialogPermission

  // MARK: - Computed Properties

  public var dialogOwnerPath: String {
    permission.dialogOwnerPath
  }

  // MARK: - Initializer

  public init(permission: any DialogPermission) {
    self.permission = permission
    isAllowed = permission.isGranted
  }

  // MARK: - Methods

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
