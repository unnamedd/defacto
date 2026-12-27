//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

extension PermissionScope {
  var steps: [LocalizedStringKey] {
    guard #available(macOS 27.3, *)
    else {
      return ["Open Settings and find **Defacto**.", "Turn it on, and enter your password."]
    }

    let add: LocalizedStringKey = "Click **+** below the list and pick **Defacto**, or find it with **Choose App…**"

    switch self {
    case .dialogOnly:
      return [
        add,
        "Click **Choose Apps** and add **CoreServicesUIAgent**. In the file window, press **⇧⌘G** and paste its path.",
        "Set it to **Always**, not **Ask First**.",
      ]

    case .wholeMac:
      return [add, "Click **Override System Protections**.", "Click **OK** on every item, then allow it."]
    }
  }

  var explanation: LocalizedStringKey {
    switch self {
    case .dialogOnly:
      "CoreServicesUIAgent is the part of macOS that asks about your default browser. Defacto gets access to nothing else."

    case .wholeMac:
      """
      macOS shows five warnings, but it’s one permission, so you can’t pick only some of them. Defacto uses it only to \
      press the button in the default browser dialog. It never reads your messages, photos or passwords.
      """
    }
  }

  var switchTitle: LocalizedStringKey {
    switch self {
    case .dialogOnly: "Didn’t work? Use the full permission"
    case .wholeMac: "Use the smaller permission"
    }
  }
}
