//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import CoreGraphics
import SwiftUI

enum NoticePicture {
  case artwork(Image)
  /// The badge tells which app is talking.
  case browser(icon: (_ pixels: Int) -> CGImage?, badge: Image)
}
