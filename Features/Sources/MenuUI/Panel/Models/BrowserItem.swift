//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics

// MARK: - BrowserItem

/// What a browser's button needs to draw itself, and what it can do.
struct BrowserItem: Identifiable {
  let id: String
  let name: String
  let icon: (_ pixels: Int) -> CGImage?
  let isDefault: Bool
  let isChosenByFocus: Bool
  let isHidden: Bool
  let select: () -> Void
  let open: () -> Void
  let showInFinder: () -> Void
  let hide: () -> Void
  let show: () -> Void
}

// MARK: - Visibility

extension BrowserItem {
  /// The default browser is always in the list, so hiding it would seem to do nothing.
  var canChangeVisibility: Bool {
    isHidden || isDefault == false
  }

  func changeVisibility() {
    guard canChangeVisibility
    else {
      return
    }

    if isHidden {
      show()
    }
    else {
      hide()
    }
  }
}
