//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension View {
  /// Runs an action when the window that this view is in closes.
  func onWindowClose(perform action: @escaping () -> Void) -> some View {
    background {
      WindowCloseObserver(action: action)
    }
  }
}
