extension Tip {
  var symbol: Symbol {
    switch self {
    case .confirmation: .tap
    case .focus: .moon
    case .icon: .brush
    case .letter: .letter
    case .login: .power
    }
  }
}
