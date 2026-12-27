//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation

extension ProcessInfo {
  /// The version of macOS the way Apple writes it: `27.3`, or `27.3.1`.
  var systemVersion: String {
    let version = operatingSystemVersion
    let name = "\(version.majorVersion).\(version.minorVersion)"
    return version.patchVersion == 0 ? name : "\(name).\(version.patchVersion)"
  }
}
