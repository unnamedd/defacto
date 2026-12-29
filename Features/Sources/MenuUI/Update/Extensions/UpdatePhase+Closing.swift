//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

extension UpdatePhase {
  /// Once the download is done, the update can’t be stopped anymore.
  var isClosable: Bool {
    switch self {
    case .installing,
         .preparing: false
    case .available,
         .checking,
         .downloading,
         .failed,
         .idle,
         .upToDate: true
    }
  }

  /// Someone who presses Escape twice to close the panel must not stop a download.
  var closesWithEscape: Bool {
    if case .downloading = self {
      false
    }
    else {
      isClosable
    }
  }
}
