import SwiftUI

extension Image {
  init(symbol: Symbol) {
    self.init(systemName: symbol.rawValue)
  }
}
