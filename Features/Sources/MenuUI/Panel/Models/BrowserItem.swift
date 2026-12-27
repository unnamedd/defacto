//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics

/// What a browser's button needs to draw itself.
struct BrowserItem: Identifiable {
  let id: String
  let name: String
  let icon: CGImage?
  let isDefault: Bool
  let select: () -> Void
}
