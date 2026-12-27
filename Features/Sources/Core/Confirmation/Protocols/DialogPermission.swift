//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// The user's permission to answer the system's default browser dialog for them.
@MainActor
public protocol DialogPermission {
  var isGranted: Bool { get }

  /// Where to find the part of the system that shows the dialog.
  var dialogOwnerPath: String { get }

  func request()
  func openSettings()
}
