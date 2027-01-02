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
  private let iconChanged: @MainActor (URL) -> Void

  // MARK: - Computed Properties

  private var hasCustomIcon: Bool {
    FileManager.default.fileExists(atPath: bundle.bundleURL.appending(path: Self.customIconFile).path)
  }

  // MARK: - Initializer

  public init(bundle: Bundle = .main, workspace: NSWorkspace = .shared) {
    self.init(bundle: bundle, workspace: workspace, iconChanged: AppRegistration(workspace: workspace).renew)
  }

  init(bundle: Bundle, workspace: NSWorkspace = .shared, iconChanged: @escaping @MainActor (URL) -> Void) {
    self.bundle = bundle
    self.workspace = workspace
    self.iconChanged = iconChanged
  }

  // MARK: - Methods

  public func apply(_ style: IconStyle) {
    let image = alternateImage(for: style)

    if image != nil || hasCustomIcon {
      workspace.setIcon(image, forFile: bundle.bundlePath)
      iconChanged(bundle.bundleURL)
    }
  }

  public func restore(_ style: IconStyle) {
    let needsCustomIcon = alternateImage(for: style) != nil

    if needsCustomIcon != hasCustomIcon {
      apply(style)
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
