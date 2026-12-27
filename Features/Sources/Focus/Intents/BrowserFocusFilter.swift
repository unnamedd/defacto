//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppIntents
import Core

/// The filter shown in System Settings > Focus. macOS runs it when a Focus starts or ends.
public struct BrowserFocusFilter: SetFocusFilterIntent {

  // MARK: - Properties

  public static let title: LocalizedStringResource = "Set Default Browser"
  public static let description: IntentDescription? = "Changes the default browser when this Focus turns on or off."

  @Parameter(title: "During this Focus")
  public var during: BrowserEntity?

  @Parameter(title: "Outside this Focus")
  public var outside: BrowserEntity?

  // MARK: - Private Properties

  @Dependency private var focusSwitcher: FocusSwitcher

  // MARK: - Computed Properties

  public var displayRepresentation: DisplayRepresentation {
    DisplayRepresentation(title: "Default Browser", subtitle: during.map { "\($0.name)" } ?? "Not set")
  }

  var rule: FocusRule? {
    during.map { FocusRule(duringIdentifier: $0.id, outsideIdentifier: outside?.id) }
  }

  // MARK: - Initializer

  public init() {}

  // MARK: - Methods

  @MainActor
  public func perform() async throws -> some IntentResult {
    await focusSwitcher.apply(rule)
    return .result()
  }
}
