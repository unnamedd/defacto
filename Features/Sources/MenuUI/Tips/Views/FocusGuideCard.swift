//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import SwiftUI
import Tips

/// How to choose a browser for a Focus. It stays open next to System Settings, to follow the steps there.
struct FocusGuideCard: View {
  let close: () -> Void
  let openFocusSettings: () -> Void

  var body: some View {
    GuideCard(
      title: Tip.focus.title,
      steps: [
        "Open Focus Settings and pick a Focus, such as **Work**.",
        "Click **Add Filter** and choose **Set Default Browser**.",
        "Pick a browser for **During this Focus**, and one for **Outside this Focus** to return to.",
      ],
      button: ActionButton(
        title: "Open Focus Settings",
        symbol: .openElsewhere,
        tint: .accentColor,
        action: openFocusSettings,
      ),
      close: close,
    )
  }
}
