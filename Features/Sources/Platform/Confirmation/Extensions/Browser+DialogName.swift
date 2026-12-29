//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Foundation

extension Browser {
  /// The name macOS uses in the default browser dialog.
  ///
  /// It can differ from the name in the Finder: "Brave Browser" is only "Brave" in the dialog.
  var dialogName: String {
    Bundle(url: applicationURL)?.object(forInfoDictionaryKey: kCFBundleNameKey as String) as? String ?? name
  }
}
