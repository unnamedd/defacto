//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

@MainActor
extension AnyTransition {
  /// The old content leaves quickly, so that the two are never readable on top of each other.
  static var dissolve: AnyTransition {
    asymmetric(
      insertion: AnyTransition(.blurReplace).animation(.smooth(duration: 0.3).delay(0.05)),
      removal: .opacity.animation(.easeOut(duration: 0.1)),
    )
  }
}
