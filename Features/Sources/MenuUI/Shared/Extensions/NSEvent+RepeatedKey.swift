//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

extension NSEvent {
  /// Whether the event is only there because the user holds the keys down.
  var isRepeatedKey: Bool {
    type == .keyDown && isARepeat
  }
}
