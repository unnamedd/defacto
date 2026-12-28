//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension Animation {
  /// For everything that moves because something was added or removed, so that it all moves together.
  static let resize = Animation.smooth(duration: 0.35)
}
