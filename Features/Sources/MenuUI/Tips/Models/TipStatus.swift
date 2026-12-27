import SwiftUI

/// What the user can do about a tip.
enum TipStatus: Equatable {
  case action(LocalizedStringKey, Symbol)
  case done
  case nothingToDo
}
