//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Recognises the buttons of the default browser dialog, such as Use "Helium" and Keep "Safari".
///
/// It works in every language because it looks only at the browser names. Both names must be there, on different
/// buttons, so that no other system dialog is ever answered.
struct ConfirmationButtons {
  let newName: String
  let currentName: String

  func indexOfNew(in titles: [String]) -> Int? {
    let mentioning = titles.indices.filter { titles[$0].contains(newName) || titles[$0].contains(currentName) }

    guard mentioning.count == 2, newName != currentName
    else {
      return nil
    }

    // One name can be part of the other, as in Firefox and Firefox Nightly, so the longer one decides.
    let isNewLonger = newName.count >= currentName.count
    let longerName = isNewLonger ? newName : currentName
    let shorterName = isNewLonger ? currentName : newName

    guard
      let longer = mentioning.first(where: { titles[$0].contains(longerName) }),
      let shorter = mentioning.first(where: { $0 != longer && titles[$0].contains(shorterName) }),
      titles[shorter].contains(longerName) == false
    else {
      return nil
    }

    return isNewLonger ? longer : shorter
  }
}
