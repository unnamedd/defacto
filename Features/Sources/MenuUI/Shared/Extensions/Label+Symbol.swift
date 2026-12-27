import SwiftUI

extension Label where Title == Text, Icon == Image {
  init(_ title: LocalizedStringKey, symbol: Symbol) {
    self.init(title, systemImage: symbol.rawValue)
  }
}
