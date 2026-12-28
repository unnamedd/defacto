//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension View {
  /// Runs an action when the window that this view is in opens or closes.
  func onWindowVisibilityChange(perform action: @escaping (_ isVisible: Bool) -> Void) -> some View {
    background {
      WindowVisibilityObserver(action: action)
    }
  }
}
