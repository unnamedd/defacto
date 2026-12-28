//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

// MARK: - FooterHint

/// The name of the icon under the pointer, or of the app when there is none.
///
/// Every name is always in its own place, and only its opacity changes. One text with changing words would move while
/// it fades, because the names are not equally wide.
struct FooterHint: View {
  let appName: String
  let nameAnimator: NameAnimator
  let item: FooterItem?

  var body: some View {
    ZStack {
      AnimatedName(name: appName, animator: nameAnimator)
        .contentShape(.rect.inset(by: -4))
        .onTapGesture(perform: nameAnimator.nameClicked)
        .fontWeight(.semibold)
        .opacity(item == nil ? 1 : 0)
        .animation(animation(isAppearing: item == nil), value: item)

      ForEach(FooterItem.allCases, id: \.self) { candidate in
        FooterItemName(item: candidate)
          .opacity(candidate == item ? 1 : 0)
          .animation(animation(isAppearing: candidate == item), value: item)
          .accessibilityHidden(true)
          .allowsHitTesting(false)
      }
    }
    .font(.callout)
    .foregroundStyle(.secondary)
    .lineLimit(1)
  }
}

// MARK: - Private Methods

private extension FooterHint {
  /// The old name leaves first, so that the two are not readable on top of each other.
  func animation(isAppearing: Bool) -> Animation {
    isAppearing ? .easeOut(duration: 0.2).delay(0.08) : .easeOut(duration: 0.12)
  }
}
