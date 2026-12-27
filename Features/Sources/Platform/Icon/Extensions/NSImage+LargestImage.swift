import AppKit

extension NSImage {
  var largestImage: CGImage? {
    var frame = CGRect(x: 0, y: 0, width: 256, height: 256)
    return cgImage(forProposedRect: &frame, context: nil, hints: nil)
  }
}
