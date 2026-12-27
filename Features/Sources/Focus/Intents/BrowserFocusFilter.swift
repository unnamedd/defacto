import AppIntents
import Core

/// The filter shown in System Settings > Focus. macOS runs it when a Focus starts or ends.
public struct BrowserFocusFilter: SetFocusFilterIntent {
  public static let title: LocalizedStringResource = "Set Default Browser"
  public static let description: IntentDescription? = "Changes the default browser when this Focus turns on or off."

  @Parameter(title: "During this Focus")
  public var during: BrowserEntity?

  @Parameter(title: "Outside this Focus")
  public var outside: BrowserEntity?

  @Dependency private var focusSwitcher: FocusSwitcher

  public init() {}

  public var displayRepresentation: DisplayRepresentation {
    DisplayRepresentation(title: "Default Browser", subtitle: during.map { "\($0.name)" } ?? "Not set")
  }

  var rule: FocusRule? {
    during.map { FocusRule(duringIdentifier: $0.identifier, outsideIdentifier: outside?.identifier) }
  }

  @MainActor
  public func perform() async throws -> some IntentResult {
    await focusSwitcher.apply(rule)
    return .result()
  }
}
