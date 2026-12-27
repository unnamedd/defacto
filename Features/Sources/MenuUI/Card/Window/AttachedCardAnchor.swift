//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import SwiftUI

/// Finds the window that a view is in, and attaches the card to it.
struct AttachedCardAnchor<Content: View>: NSViewRepresentable {
  let isPresented: Bool
  let staysOpen: Bool
  let gap: CGFloat
  let content: Content

  func makeCoordinator() -> AttachedCardPresenter<Content> {
    AttachedCardPresenter(content: content, gap: gap)
  }

  func makeNSView(context: Context) -> WindowObservingView {
    let presenter = context.coordinator
    return WindowObservingView { presenter.attach(to: $0) }
  }

  func updateNSView(_ view: WindowObservingView, context: Context) {
    context.coordinator.show(content, isPresented: isPresented, staysOpen: staysOpen)
  }

  static func dismantleNSView(_ view: WindowObservingView, coordinator: AttachedCardPresenter<Content>) {
    coordinator.detach()
  }
}
