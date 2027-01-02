//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

final class AppIconMock: IconStyleStore, AppIconChanger {
  var style = IconStyle.dial
  private(set) var applied: [IconStyle] = []
  private(set) var restored: [IconStyle] = []

  func apply(_ style: IconStyle) {
    applied.append(style)
  }

  func restore(_ style: IconStyle) {
    restored.append(style)
  }
}
