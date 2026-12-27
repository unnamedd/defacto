//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppKit

// MARK: - ChosenIconReader

/// Finds the icon the user chose inside another app.
///
/// macOS has no shared place for that choice. Some apps, such as Crest, save the name of the chosen image in a setting
/// that ends in "appIcon", so this looks for one that matches an image in the app.
struct ChosenIconReader {
  private static let keySuffix = "appicon"

  func icon(forApplicationAt applicationURL: URL) -> NSImage? {
    guard let bundle = Bundle(url: applicationURL), let identifier = bundle.bundleIdentifier
    else {
      return nil
    }

    return Self.imageNames(in: settings(for: identifier)).lazy.compactMap(bundle.image(forResource:)).first
  }

  static func imageNames(in settings: [String: Any]) -> [String] {
    settings
      .filter { $0.key.lowercased().hasSuffix(keySuffix) }
      .sorted { $0.key < $1.key }
      .compactMap { $0.value as? String }
      .filter { $0.isEmpty == false }
  }
}

// MARK: - Private Methods

private extension ChosenIconReader {
  func settings(for identifier: String) -> [String: Any] {
    CFPreferencesAppSynchronize(identifier as CFString)

    return CFPreferencesCopyMultiple(
      nil,
      identifier as CFString,
      kCFPreferencesCurrentUser,
      kCFPreferencesAnyHost,
    ) as? [String: Any] ?? [:]
  }
}
