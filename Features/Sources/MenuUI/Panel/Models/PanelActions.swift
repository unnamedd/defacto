//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// What the panel asks the app to do.
public struct PanelActions {
  let checkForUpdates: () -> Void
  let openFocusSettings: () -> Void
  let quit: () -> Void

  public init(
    checkForUpdates: @escaping () -> Void,
    openFocusSettings: @escaping () -> Void,
    quit: @escaping () -> Void,
  ) {
    self.checkForUpdates = checkForUpdates
    self.openFocusSettings = openFocusSettings
    self.quit = quit
  }
}
