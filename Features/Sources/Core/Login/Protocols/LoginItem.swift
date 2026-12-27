//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// The system's record of whether the app opens at login.
@MainActor
public protocol LoginItem {
  var isEnabled: Bool { get }

  func enable() throws
  func disable() throws
}
