//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import UpdateFlow

extension AboutInfo {
  /// What the texts about an update say about this app.
  var updatedApp: UpdatedApp {
    UpdatedApp(name: name, version: version)
  }
}
