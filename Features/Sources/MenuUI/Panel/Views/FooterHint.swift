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
  let item: FooterItem?

  var body: some View {
    ZStack {
      Text(appName)
        .fontWeight(.semibold)
        .opacity(item == nil ? 1 : 0)
        .animation(animation(isAppearing: item == nil), value: item)
        .accessibilityAddTraits(.isHeader)

      ForEach(FooterItem.allCases, id: \.self) { candidate in
        Text(candidate.title)
          .opacity(candidate == item ? 1 : 0)
          .animation(animation(isAppearing: candidate == item), value: item)
          .accessibilityHidden(true)
      }
    }
    .font(.callout)
    .foregroundStyle(.secondary)
    .lineLimit(1)
    .allowsHitTesting(false)
  }
}

// MARK: - Private Methods

private extension FooterHint {
  /// The old name leaves first, so that the two are not readable on top of each other.
  func animation(isAppearing: Bool) -> Animation {
    isAppearing ? .easeOut(duration: 0.2).delay(0.08) : .easeOut(duration: 0.12)
  }
}
