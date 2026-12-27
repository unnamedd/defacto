/// Remembers the chosen icon.
@MainActor
public protocol IconStyleStore: AnyObject {
  var style: IconStyle { get set }
}
