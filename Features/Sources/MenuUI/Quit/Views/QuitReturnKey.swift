//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

/// Lets Return answer the question in the quit card. The card never has the keyboard, so this is in the panel, where
/// nobody sees it.
struct QuitReturnKey: View {
  let isAsking: Bool
  let quitApp: () -> Void

  var body: some View {
    if isAsking {
      Button("Quit", action: quitApp)
        .keyboardShortcut(.defaultAction)
        .opacity(0)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
  }
}
