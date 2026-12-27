import Core
import Foundation

public final class DefaultsIconStyleStore: IconStyleStore {
  private static let key = "menuBarSymbol"

  private let defaults: UserDefaults

  public init(defaults: UserDefaults = .standard) {
    self.defaults = defaults
  }

  public var style: IconStyle {
    get { defaults.string(forKey: Self.key).flatMap(IconStyle.init) ?? .dial }
    set { defaults.set(newValue.rawValue, forKey: Self.key) }
  }
}
