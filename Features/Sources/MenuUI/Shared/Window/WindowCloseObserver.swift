//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import SwiftUI

/// Notices when the window that a view is in closes. SwiftUI keeps the menu bar panel’s views alive, so `onDisappear`
/// is not reliable there.
struct WindowCloseObserver: NSViewRepresentable {
  let action: () -> Void

  func makeCoordinator() -> WindowCloseCoordinator {
    WindowCloseCoordinator(action: action)
  }

  func makeNSView(context: Context) -> WindowObservingView {
    let coordinator = context.coordinator
    return WindowObservingView { coordinator.observe($0) }
  }

  func updateNSView(_ view: WindowObservingView, context: Context) {
    context.coordinator.action = action
  }
}
