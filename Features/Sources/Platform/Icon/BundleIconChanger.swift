//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import AppSettings
import Core

// MARK: - BundleIconChanger

/// Changes the app's icon in Finder to one of the pictures in its bundle.
public struct BundleIconChanger: AppIconChanger {

  // MARK: - Private Properties

  private let bundle: Bundle
  private let icon: BundleIcon

  // MARK: - Initializer

  public init(bundle: Bundle = .main) {
    self.bundle = bundle
    icon = BundleIcon(application: bundle.bundleURL)
  }

  // MARK: - Methods

  public func apply(_ style: IconStyle) {
    icon.apply(alternateImage(for: style))
  }

  public func restore(_ style: IconStyle) {
    icon.restore(alternateImage(for: style))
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
