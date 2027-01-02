//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Observation

/// Holds the chosen icon and keeps the app in step with it.
@MainActor
@Observable
public final class AppIcon {

  // MARK: - Properties

  public private(set) var style: IconStyle

  // MARK: - Private Properties

  private let store: any IconStyleStore
  private let changer: any AppIconChanger

  // MARK: - Initializer

  public init(store: any IconStyleStore, changer: any AppIconChanger) {
    self.store = store
    self.changer = changer
    style = store.style
  }

  // MARK: - Methods

  public func choose(_ style: IconStyle) {
    self.style = style
    store.style = style
    changer.apply(style)
  }

  /// Installing an update restores the original icon, so this puts the chosen one back.
  public func restore() {
    changer.restore(style)
  }
}
