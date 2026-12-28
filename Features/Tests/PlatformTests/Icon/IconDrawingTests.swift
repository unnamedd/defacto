//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
@testable import Platform
import Testing

struct IconDrawingTests {
  @Test(arguments: [52, 104])
  func `an icon has exactly the pixels it needs, and white stays white`(pixels: Int) throws {
    let white = NSImage(size: CGSize(width: 512, height: 512), flipped: false) { bounds in
      NSColor.white.setFill()
      bounds.fill()
      return true
    }

    let image = try #require(white.drawn(pixels: pixels))
    let middle = try #require(NSBitmapImageRep(cgImage: image).colorAt(x: pixels / 2, y: pixels / 2))

    #expect(image.width == pixels)
    #expect(image.height == pixels)
    #expect(middle.redComponent > 0.99)
    #expect(middle.alphaComponent > 0.99)
  }
}
