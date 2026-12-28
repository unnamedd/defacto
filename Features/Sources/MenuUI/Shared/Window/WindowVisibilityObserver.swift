//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import SwiftUI

/// Notices when the window that a view is in opens and closes. SwiftUI keeps the menu bar panel’s views alive, so
/// `onAppear` and `onDisappear` are not reliable there.
struct WindowVisibilityObserver: NSViewRepresentable {
  let action: (Bool) -> Void

  func makeCoordinator() -> WindowVisibilityCoordinator {
    WindowVisibilityCoordinator(action: action)
  }

  func makeNSView(context: Context) -> WindowObservingView {
    let coordinator = context.coordinator
    return WindowObservingView { coordinator.observe($0) }
  }

  func updateNSView(_ view: WindowObservingView, context: Context) {
    context.coordinator.action = action
  }
}
