public extension Browser {
  /// The first letter of the name, shown in the menu bar.
  var initial: String {
    name.prefix(1).uppercased()
  }
}
