//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

final class AppIconMock: IconStyleStore, AppIconChanger {
  var style = IconStyle.dial
  private(set) var applied: [IconStyle] = []

  func apply(_ style: IconStyle) {
    applied.append(style)
  }
}
