//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import DesignSystem
import Notices
import SwiftUI

/// A browser’s icon. The badge tells which app is talking.
struct BrowserPicture: View {
  let icon: (_ pixels: Int) -> CGImage?
  let badge: Image

  var body: some View {
    ApplicationIcon(image: icon, side: Notice.pictureSide, placeholder: .globe)
      .modifier(NoticeBadge(image: badge))
  }
}
