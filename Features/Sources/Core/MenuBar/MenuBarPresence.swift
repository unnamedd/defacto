//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Observation

/// Holds whether the icon is in the menu bar.
///
/// The app goes on without its icon, so that a Focus can still switch the browser. Only the user decides whether the
/// icon stays: nothing else brings it back for longer than the panel is open.
@MainActor
@Observable
public final class MenuBarPresence {

  // MARK: - Properties

  /// What the user wants.
  public private(set) var isWanted: Bool {
    didSet {
      store.isInMenuBar = isWanted
    }
  }

  /// The panel hangs from the icon, so the icon is there until the panel is closed.
  public var isPanelOpen = false

  // MARK: - Private Properties

  private let store: any MenuBarPresenceStore

  // MARK: - Computed Properties

  public var isVisible: Bool {
    isWanted || isPanelOpen
  }

  // MARK: - Initializer

  public init(store: any MenuBarPresenceStore) {
    self.store = store
    isWanted = store.isInMenuBar
  }

  // MARK: - Methods

  public func show() {
    isWanted = true
  }

  public func hide() {
    isWanted = false
  }

  /// The user can also drag the icon out of the menu bar. An icon that appears says nothing about what they want,
  /// because it may only be there for the panel.
  public func iconChanged(isVisible: Bool) {
    if isVisible == false {
      hide()
    }
  }
}
