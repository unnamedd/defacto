//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core
import SwiftUI

// MARK: - Artwork

extension IconStyle {
  /// The app icon for this style. It comes with the app, because macOS can return a placeholder after an update.
  var artwork: Image {
    #if DEBUG
      if let badged = Bundle.main.image(forResource: badgedName) {
        return Image(nsImage: badged.withoutMargin)
      }
    #endif

    return switch self {
    case .crown: Image("CrownIcon", bundle: .module)
    case .dial: Image("DialIcon", bundle: .module)
    case .pointer: Image("PointerIcon", bundle: .module)
    }
  }
}

// MARK: - Debug

#if DEBUG
  private extension IconStyle {
    /// The icon with a badge, which only the debug version of the app contains.
    var badgedName: String {
      switch self {
      case .crown: "CrownIcon"
      case .dial: "AppIcon"
      case .pointer: "PointerIcon"
      }
    }
  }

  private extension NSImage {
    /// macOS leaves room around an app's icon, and the other artwork has none.
    var withoutMargin: NSImage {
      let content = CGRect(origin: .zero, size: size).insetBy(dx: size.width * 0.094, dy: size.height * 0.094)

      return NSImage(size: content.size, flipped: false) { bounds in
        self.draw(in: bounds, from: content, operation: .sourceOver, fraction: 1)
        return true
      }
    }
  }
#endif
