//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core
@testable import Platform
import Testing

// MARK: - BundleIconChangerTests

@MainActor
struct BundleIconChangerTests {
  @Test
  func `writes the icon at launch only when it is missing`() throws {
    let bundle = try temporaryBundle()
    defer { try? FileManager.default.removeItem(at: bundle.bundleURL) }
    var changes = 0
    let changer = BundleIconChanger(bundle: bundle) { _ in changes += 1 }

    changer.restore(.dial)
    #expect(changes == 0)

    changer.restore(.crown)
    #expect(changes == 1)
    #expect(hasIcon(bundle))

    changer.restore(.crown)
    #expect(changes == 1)
  }

  @Test
  func `the original icon removes the chosen one`() throws {
    let bundle = try temporaryBundle()
    defer { try? FileManager.default.removeItem(at: bundle.bundleURL) }
    var changes = 0
    let changer = BundleIconChanger(bundle: bundle) { _ in changes += 1 }

    changer.apply(.crown)
    changer.apply(.dial)
    #expect(hasIcon(bundle) == false)
    #expect(changes == 2)

    changer.apply(.dial)
    #expect(changes == 2)
  }
}

// MARK: - Private Methods

private extension BundleIconChangerTests {
  func hasIcon(_ bundle: Bundle) -> Bool {
    FileManager.default.fileExists(atPath: bundle.bundleURL.appending(path: "Icon\r").path)
  }

  /// A folder that looks like an app, with a picture for the crown.
  func temporaryBundle() throws -> Bundle {
    let folder = FileManager.default.temporaryDirectory.appending(path: "\(UUID().uuidString).bundle")
    let resources = folder.appending(path: "Contents/Resources")
    try FileManager.default.createDirectory(at: resources, withIntermediateDirectories: true)

    let picture = try #require(NSBitmapImageRep(
      bitmapDataPlanes: nil,
      pixelsWide: 16,
      pixelsHigh: 16,
      bitsPerSample: 8,
      samplesPerPixel: 4,
      hasAlpha: true,
      isPlanar: false,
      colorSpaceName: .deviceRGB,
      bytesPerRow: 0,
      bitsPerPixel: 0,
    ))
    let data = try #require(picture.representation(using: .png, properties: [:]))
    try data.write(to: resources.appending(path: "CrownIcon.png"))

    return try #require(Bundle(url: folder))
  }
}
