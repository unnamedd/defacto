//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// A frame whose height really changes with every step of an animation. There is no frame without a height.
///
/// SwiftUI gives a window the final size right away when only the content is animated, so the window would jump.
struct AnimatedHeight: ViewModifier, Animatable {
  var height: CGFloat?

  nonisolated var animatableData: CGFloat {
    get { height ?? 0 }
    set { height = height == nil ? nil : newValue }
  }

  func body(content: Content) -> some View {
    content.frame(height: height, alignment: .top)
  }
}
