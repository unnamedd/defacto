//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import SwiftUI

struct NumberedSteps: View {
  let steps: [LocalizedStringKey]

  var body: some View {
    ForEach(Array(steps.enumerated()), id: \.offset) { index, step in
      NumberedStep(number: index + 1, text: step)
    }
  }
}
