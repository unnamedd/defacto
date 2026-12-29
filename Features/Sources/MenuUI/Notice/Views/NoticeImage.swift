//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct NoticeImage: View {
  private static let side: CGFloat = 36

  let picture: NoticePicture

  var body: some View {
    switch picture {
    case let .artwork(image):
      image
        .resizable()
        .frame(width: Self.side, height: Self.side)
        .accessibilityHidden(true)

    case let .browser(icon, badge):
      ApplicationIcon(image: icon, side: Self.side)
        .modifier(NoticeBadge(image: badge))
    }
  }
}
