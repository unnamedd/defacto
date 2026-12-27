//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

extension UpdateAction {
  init?(phase: UpdatePhase) {
    switch phase {
    case .available: self = .install
    case .downloading: self = .cancel
    case .failed: self = .retry
    case .checking,
         .idle,
         .installing,
         .preparing,
         .upToDate: return nil
    }
  }
}
