//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppIntents
import Core

/// Connects this module's intents to the app's objects.
public struct FocusIntents: AppIntentsPackage {
  @MainActor
  public static func register(switcher: BrowserSwitcher, hiddenBrowsers: HiddenBrowsers, focusSwitcher: FocusSwitcher) {
    AppDependencyManager.shared.add(dependency: switcher)
    AppDependencyManager.shared.add(dependency: hiddenBrowsers)
    AppDependencyManager.shared.add(dependency: focusSwitcher)
  }

  /// Applies a Focus change that happened while the app was not running.
  @MainActor
  public static func catchUp(_ focusSwitcher: FocusSwitcher) async {
    guard let filter = try? await BrowserFocusFilter.current
    else {
      return
    }

    await focusSwitcher.apply(filter.rule)
  }
}
