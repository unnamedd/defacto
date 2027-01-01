//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

#if DEBUG
  import AppKit
  import AppSettings
  import SwiftUI

  // MARK: - DebugMenuBarIcon

  /// A ladybug in the menu bar while the icon of Defacto Debug is hidden, so that nobody forgets that it is running.
  ///
  /// A forgotten copy does harm: macOS tells no copy about a Focus while two of them are running. This is a status item
  /// of AppKit, because a click on a `MenuBarExtra` can only open its own panel or menu.
  @MainActor
  final class DebugMenuBarIcon: NSObject {

    // MARK: - Properties

    /// The color of everything from Defacto Debug in the menu bar.
    static let tint = Color.orange.opacity(0.7)

    // MARK: - Private Properties

    private static let title = "Defacto Debug is running"

    private let presence: MenuBarPresence
    private let action: () -> Void

    /// Only made once: macOS doesn’t show a new one after the first was removed.
    private var item: NSStatusItem?

    // MARK: - Initializer

    init(presence: MenuBarPresence, action: @escaping () -> Void) {
      self.presence = presence
      self.action = action
      super.init()
    }

    // MARK: - Methods

    /// The panel brings the real icon back while it is open, and hangs from it. The ladybug steps aside until then.
    func observe() async {
      let presence = presence

      for await isIconVisible in Observations({ presence.isVisible }) {
        if isIconVisible {
          hide()
        }
        else {
          show()
        }
      }
    }

    // MARK: - Actions

    @objc private func clicked() {
      action()
    }
  }

  // MARK: - Private Methods

  private extension DebugMenuBarIcon {
    var image: NSImage? {
      NSImage(systemSymbolName: "ladybug.fill", accessibilityDescription: Self.title)?
        .withSymbolConfiguration(.init(paletteColors: [NSColor(Self.tint)]))
    }

    func makeItem() -> NSStatusItem {
      let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
      // With its own name, macOS remembers its place apart from the one of the real icon.
      item.autosaveName = "DebugIcon"
      item.button?.image = image
      item.button?.toolTip = Self.title
      item.button?.target = self
      item.button?.action = #selector(clicked)
      return item
    }

    func show() {
      let item = item ?? makeItem()
      item.isVisible = true
      self.item = item
    }

    /// The window of a hidden item stays where it was, and the panel would hang from it instead of from the real icon.
    func hide() {
      item?.isVisible = false
      item?.button?.window?.setFrame(.zero, display: false)
    }
  }
#endif
