//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct NoticeText: View {
  let notice: Notice

  var body: some View {
    VStack(alignment: .leading, spacing: 1) {
      HStack(spacing: 5) {
        Text(notice.title)
          .font(.headline)

        if notice.isChosenByFocus {
          FocusMoon(isShown: true)
            // It is taller than the title, and would push the second line down.
            .frame(height: 0)
        }
      }

      Text(notice.detail)
        .font(.callout)
        .foregroundStyle(.secondary)
    }
    .lineLimit(1)
  }
}
