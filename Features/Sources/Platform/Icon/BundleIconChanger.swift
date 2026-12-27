//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import Core

// MARK: - BundleIconChanger

/// Changes the app's icon in Finder. The original icon follows light and dark mode, so it is used as it is.
public struct BundleIconChanger: AppIconChanger {

  // MARK: - Private Properties

  private static let customIconFile = "Icon\r"

  private let bundle: Bundle
  private let workspace: NSWorkspace

  // MARK: - Computed Properties

  private var hasCustomIcon: Bool {
    FileManager.default.fileExists(atPath: bundle.bundleURL.appending(path: Self.customIconFile).path)
  }

  // MARK: - Initializer

  public init(bundle: Bundle = .main, workspace: NSWorkspace = .shared) {
    self.bundle = bundle
    self.workspace = workspace
  }

  // MARK: - Methods

  public func apply(_ style: IconStyle) {
    let image = alternateImage(for: style)

    if image != nil || hasCustomIcon {
      workspace.setIcon(image, forFile: bundle.bundlePath)
    }
  }
}

// MARK: - Private Methods

private extension BundleIconChanger {
  func alternateImage(for style: IconStyle) -> NSImage? {
    switch style {
    case .crown: bundle.image(forResource: "CrownIcon")
    case .dial: nil
    case .pointer: bundle.image(forResource: "PointerIcon")
    }
  }
}
