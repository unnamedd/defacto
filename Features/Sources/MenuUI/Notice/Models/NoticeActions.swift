//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// What the user can do with a notice.
struct NoticeActions {
  let click: () -> Void
  let close: () -> Void
  let hover: (Bool) -> Void
  let drag: () -> Void
  let drop: () -> Void
}
