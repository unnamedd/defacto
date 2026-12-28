//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import SwiftUI

@MainActor
extension NSImage {
  /// Draws a view as a menu bar icon. Without a tint, macOS colors it to match the menu bar.
  ///
  /// It is drawn once for normal and once for Retina displays, so that it is sharp on both.
  convenience init(menuBarIcon view: some View, tint: Color? = nil, description: String) {
    let renderer = ImageRenderer(content: view.foregroundStyle(tint ?? .black))
    let representations = [1.0, 2.0].compactMap { scale -> NSImageRep? in
      renderer.scale = scale

      return renderer.cgImage.map { image in
        let representation = NSBitmapImageRep(cgImage: image)
        representation.size = CGSize(width: CGFloat(image.width) / scale, height: CGFloat(image.height) / scale)
        return representation
      }
    }

    self.init(size: representations.first?.size ?? .zero)
    addRepresentations(representations)
    isTemplate = tint == nil
    accessibilityDescription = description
  }
}
