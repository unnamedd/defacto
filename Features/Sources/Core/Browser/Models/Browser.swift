import Foundation

/// A web browser installed on this Mac.
public struct Browser: Hashable, Sendable {
  public let identifier: String
  public let name: String
  public let applicationURL: URL

  public init(identifier: String, name: String, applicationURL: URL) {
    self.identifier = identifier
    self.name = name
    self.applicationURL = applicationURL
  }
}
