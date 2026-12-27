//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

extension UpdatePhase {
  /// Nothing happens anymore after this step, and the user has nothing to answer.
  var isResult: Bool {
    switch self {
    case .failed,
         .upToDate: true
    case .available,
         .checking,
         .downloading,
         .idle,
         .installing,
         .preparing: false
    }
  }
}
