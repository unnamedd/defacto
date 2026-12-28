//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics

/// What a hidden browser's row in Settings needs to draw itself, and to bring the browser back.
struct HiddenBrowserItem: Identifiable {
  let id: String
  let name: String
  let icon: (_ pixels: Int) -> CGImage?
  let show: () -> Void
}
