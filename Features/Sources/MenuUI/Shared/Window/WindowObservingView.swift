//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

final class WindowObservingView: NSView {

  // MARK: - Private Properties

  private let windowChanged: (NSWindow?) -> Void

  // MARK: - Initializer

  init(windowChanged: @escaping (NSWindow?) -> Void) {
    self.windowChanged = windowChanged
    super.init(frame: .zero)
  }

  @available(*, unavailable)
  required init?(coder: NSCoder) {
    nil
  }

  // MARK: - Methods

  override func viewDidMoveToWindow() {
    super.viewDidMoveToWindow()
    windowChanged(window)
  }
}
