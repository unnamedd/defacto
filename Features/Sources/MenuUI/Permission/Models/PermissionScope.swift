//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// The two ways macOS offers this permission. Each has its own steps and consequences.
enum PermissionScope {
  case dialogOnly
  case wholeMac

  /// Choosing single apps came with macOS 27.3.
  static var preferred: PermissionScope {
    if #available(macOS 27.3, *) {
      .dialogOnly
    }
    else {
      .wholeMac
    }
  }

  var other: PermissionScope {
    self == .dialogOnly ? .wholeMac : .dialogOnly
  }
}
