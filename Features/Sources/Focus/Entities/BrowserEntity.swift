import AppIntents
import Core

// MARK: - BrowserEntity

/// A browser as shown in the Focus settings.
public struct BrowserEntity: AppEntity {
  public static let typeDisplayRepresentation: TypeDisplayRepresentation = "Browser"
  public static let defaultQuery = BrowserEntityQuery()

  let identifier: String
  let name: String

  // swiftlint:disable:next no_abbreviation_id
  public var id: String {
    identifier
  }

  public var displayRepresentation: DisplayRepresentation {
    DisplayRepresentation(title: "\(name)")
  }
}

extension BrowserEntity {
  init(_ browser: Browser) {
    self.init(identifier: browser.identifier, name: browser.name)
  }
}
