//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit
import MenuBar
import SwiftUI

// MARK: - HangingPanelPresenter

/// Opens the panel for someone who hid the icon. The icon is only in the menu bar while the panel is open.
///
/// macOS has no way for an app to open the panel of its own `MenuBarExtra`, so this shows the same one in a window that
/// looks and behaves like it.
@MainActor
public final class HangingPanelPresenter: NSObject {

  // MARK: - Private Properties

  private let viewModel: BrowserPanel.ViewModel
  private lazy var window = HangingPanelWindow()
  private lazy var host = makeHost()
  private weak var icon: NSWindow?
  private var opening: Task<Void, Never>?

  // MARK: - Initializer

  public init(viewModel: BrowserPanel.ViewModel) {
    self.viewModel = viewModel
    super.init()
  }

  // MARK: - Methods

  public func open() {
    viewModel.panelWillOpen()
    opening?.cancel()
    opening = Task { [weak self] in
      let icon = await NSApplication.shared.menuBarIcon(within: .milliseconds(600))

      if Task.isCancelled == false {
        self?.open(below: icon)
      }
    }
  }

  // MARK: - Notifications

  /// The panel grows downwards when browsers come and go. It also follows the icon, which can still move when macOS
  /// makes room for it.
  @objc private func place() {
    if let placement, window.isVisible {
      window.setFrame(placement.frame(for: size), display: true)
    }
  }
}

// MARK: - Private Methods

private extension HangingPanelPresenter {
  var placement: HangingPanelPlacement? {
    (icon?.screen ?? NSScreen.main).map { HangingPanelPlacement(icon: icon?.frame, area: $0.visibleFrame) }
  }

  func open(below icon: NSWindow?) {
    follow(icon)

    if let placement {
      window.open(at: placement.frame(for: size))
    }
  }

  func follow(_ icon: NSWindow?) {
    let move = NSWindow.didMoveNotification
    NotificationCenter.default.removeObserver(self, name: move, object: nil)
    self.icon = icon

    if let icon {
      NotificationCenter.default.addObserver(self, selector: #selector(place), name: move, object: icon)
    }
  }

  var size: CGSize {
    host.sizeThatFits(in: .zero)
  }

  func makeHost() -> NSHostingController<HangingPanelSurface> {
    let host = NSHostingController(rootView: HangingPanelSurface(
      viewModel: viewModel,
      sizeChanged: { [weak self] in self?.place() },
      close: { [weak self] in self?.window.orderOut(nil) },
    ))
    host.sizingOptions = []
    window.contentView = CardContainerView(content: host.view)
    return host
  }
}

private extension NSApplication {
  /// Waits until the icon is in its place. The other icons make room for it first.
  func menuBarIcon(within limit: Duration) async -> NSWindow? {
    let deadline = ContinuousClock.now + limit
    var place: CGRect?

    while Task.isCancelled == false, ContinuousClock.now < deadline {
      let icon = menuBarIconWindow

      if let icon, icon.frame == place {
        return icon
      }

      place = icon?.frame
      try? await Task.sleep(for: .milliseconds(30))
    }

    return menuBarIconWindow
  }
}
