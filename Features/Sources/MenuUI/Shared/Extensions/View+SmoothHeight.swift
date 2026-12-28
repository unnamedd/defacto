//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension View {
  /// Lets the window around this view grow and shrink smoothly with it. Never use it inside another one.
  func smoothHeight() -> some View {
    modifier(SmoothHeight())
  }
}
