import SwiftUI

extension UpdateAction {
  var title: LocalizedStringKey {
    switch self {
    case .cancel: "Cancel"
    case .install: "Update Now"
    case .retry: "Try Again"
    }
  }

  var symbol: Symbol {
    switch self {
    case .cancel: .cancel
    case .install: .downloadFilled
    case .retry: .retry
    }
  }
}
