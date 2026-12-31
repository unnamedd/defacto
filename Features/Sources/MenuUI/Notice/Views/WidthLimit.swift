//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI

// MARK: - WidthLimit

/// Gives a view as much width as it wants, up to a limit. A frame with a maximum would let it grow past that.
struct WidthLimit: Layout {
  let width: CGFloat

  func sizeThatFits(proposal _: ProposedViewSize, subviews: Subviews, cache _: inout ()) -> CGSize {
    subviews.first.map(size) ?? .zero
  }

  func placeSubviews(in bounds: CGRect, proposal _: ProposedViewSize, subviews: Subviews, cache _: inout ()) {
    if let view = subviews.first {
      view.place(at: bounds.origin, proposal: ProposedViewSize(size(of: view)))
    }
  }
}

// MARK: - Private Methods

private extension WidthLimit {
  func size(of view: LayoutSubview) -> CGSize {
    let width = min(view.sizeThatFits(.unspecified).width, width)
    return view.sizeThatFits(ProposedViewSize(width: width, height: nil))
  }
}
