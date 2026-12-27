import AppKit

final class WindowObservingView: NSView {
  private let windowChanged: (NSWindow?) -> Void

  init(windowChanged: @escaping (NSWindow?) -> Void) {
    self.windowChanged = windowChanged
    super.init(frame: .zero)
  }

  @available(*, unavailable)
  required init?(coder: NSCoder) {
    nil
  }

  override func viewDidMoveToWindow() {
    super.viewDidMoveToWindow()
    windowChanged(window)
  }
}
