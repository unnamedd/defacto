import CoreGraphics

/// What a browser's button needs to draw itself.
struct BrowserItem {
  let identifier: String
  let name: String
  let icon: CGImage?
  let isDefault: Bool
  let select: () -> Void
}
