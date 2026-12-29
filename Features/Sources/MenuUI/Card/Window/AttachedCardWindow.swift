//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

/// A window that never takes the focus, because the menu bar panel closes when it loses it.
final class AttachedCardWindow: BorderlessPanel {
  init() {
    // System Settings can open in another space, and a guide has to be there too.
    super.init(collectionBehavior: [.canJoinAllSpaces, .fullScreenAuxiliary])
  }

  override var canBecomeKey: Bool {
    false
  }
}
