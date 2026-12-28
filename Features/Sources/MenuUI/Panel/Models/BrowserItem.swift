//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics

/// What a browser's button needs to draw itself, and what it can do.
struct BrowserItem: Identifiable {
  let id: String
  let name: String
  let icon: (_ pixels: Int) -> CGImage?
  let isDefault: Bool
  let isHidden: Bool
  let select: () -> Void
  let open: () -> Void
  let showInFinder: () -> Void
  let hide: () -> Void
  let show: () -> Void
}
