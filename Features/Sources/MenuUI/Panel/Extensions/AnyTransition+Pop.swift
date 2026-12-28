//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

@MainActor
extension AnyTransition {
  /// For a browser, or the eye next to its name: it leaves quickly, and grows into the space the others make for it.
  static var pop: AnyTransition {
    let shape = AnyTransition.scale(scale: 0.8).combined(with: .opacity)

    return asymmetric(
      insertion: shape.animation(.smooth(duration: 0.3).delay(0.08)),
      removal: shape.animation(.easeOut(duration: 0.15)),
    )
  }
}
