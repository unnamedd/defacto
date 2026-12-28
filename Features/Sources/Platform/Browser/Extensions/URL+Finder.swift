//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation

extension URL {
  /// Where people find this app. Safari is really in a hidden system folder, but the Finder shows it in Applications.
  var inFinder: URL {
    let familiar = URL(filePath: "/Applications").appending(path: lastPathComponent)

    return path.hasPrefix("/System/Volumes/") && FileManager.default.fileExists(atPath: familiar.path) ? familiar : self
  }
}
