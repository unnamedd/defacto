//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

extension NSImage {
  /// Lets macOS draw the image at exactly this size. App icons have their own drawing for small sizes, and a large one
  /// that is scaled down looks dull next to it.
  func drawn(pixels: Int) -> CGImage? {
    guard
      let colorSpace = CGColorSpace(name: CGColorSpace.displayP3),
      let context = CGContext(
        data: nil,
        width: pixels,
        height: pixels,
        bitsPerComponent: 8,
        bytesPerRow: 0,
        space: colorSpace,
        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue,
      )
    else {
      return nil
    }

    context.interpolationQuality = .high

    NSGraphicsContext.saveGraphicsState()
    defer { NSGraphicsContext.restoreGraphicsState() }
    NSGraphicsContext.current = NSGraphicsContext(cgContext: context, flipped: false)
    draw(in: CGRect(x: 0, y: 0, width: pixels, height: pixels))

    return context.makeImage()
  }
}
