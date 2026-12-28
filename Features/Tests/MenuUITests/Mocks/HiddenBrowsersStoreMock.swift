//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core

final class HiddenBrowsersStoreMock: HiddenBrowsersStore {
  var hiddenIdentifiers: Set<String> = []
}
