import Core
import SwiftUI

extension IconStyle {
  var title: LocalizedStringKey {
    switch self {
    case .crown: "Crowned Globe"
    case .dial: "Selector Dial"
    case .pointer: "One Click"
    }
  }
}
