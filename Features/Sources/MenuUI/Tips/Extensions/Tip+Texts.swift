//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension Tip {
  var title: LocalizedStringKey {
    switch self {
    case .confirmation: "Skip the confirmation"
    case .focus: "A browser for each Focus"
    case .icon: "Make it yours"
    case .letter: "Know before you click"
    case .login: "Always ready"
    case .menu: "More with a right-click"
    }
  }

  var text: LocalizedStringKey {
    switch self {
    case .confirmation:
      "macOS asks before every switch, also when a Focus makes it. Defacto can answer for you."
    case .focus:
      "Turn on Work, and links open in your work browser. Turn it off, and your own browser comes back."
    case .icon:
      "Choose between three icons. The menu bar follows your choice."
    case .letter:
      "The letter in the menu bar is the first letter of your default browser."
    case .login:
      "Open Defacto at login, so that it’s there when a Focus starts."
    case .menu:
      "Right-click a browser to open it, show it in the Finder, or hide it. An Option-click hides it right away, and Settings brings it back."
    }
  }

  var steps: [LocalizedStringKey] {
    switch self {
    case .focus:
      [
        "Open Focus Settings and pick a Focus, such as **Work**.",
        "Click **Add Filter** and choose **Set Default Browser**.",
        "Pick a browser for **During this Focus**, and one for **Outside this Focus** to return to.",
      ]

    case .confirmation,
         .icon,
         .letter,
         .login,
         .menu:
      []
    }
  }
}
