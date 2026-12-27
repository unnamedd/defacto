import AppKit
import Core

/// Changes the app's icon in Finder. The original icon follows light and dark mode, so it is used as it is.
public struct BundleIconChanger: AppIconChanger {
  private static let customIconFile = "Icon\r"

  private let bundle: Bundle
  private let workspace: NSWorkspace

  public init(bundle: Bundle = .main, workspace: NSWorkspace = .shared) {
    self.bundle = bundle
    self.workspace = workspace
  }

  public func apply(_ style: IconStyle) {
    let image = alternateImage(for: style)

    if image != nil || hasCustomIcon {
      workspace.setIcon(image, forFile: bundle.bundlePath)
    }
  }

  private var hasCustomIcon: Bool {
    FileManager.default.fileExists(atPath: bundle.bundleURL.appending(path: Self.customIconFile).path)
  }

  private func alternateImage(for style: IconStyle) -> NSImage? {
    switch style {
    case .crown: bundle.image(forResource: "CrownIcon")
    case .dial: nil
    case .pointer: bundle.image(forResource: "PointerIcon")
    }
  }
}
