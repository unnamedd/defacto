//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Changes the icon that the system shows for the app.
@MainActor
public protocol AppIconChanger {
  func apply(_ style: IconStyle)

  /// Changes the icon only if the system doesn’t show it already.
  func restore(_ style: IconStyle)
}
