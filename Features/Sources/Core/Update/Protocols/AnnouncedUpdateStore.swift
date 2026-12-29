//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

/// Remembers the last version the user was told about, so that nobody hears about it twice.
@MainActor
public protocol AnnouncedUpdateStore: AnyObject {
  var announcedVersion: String? { get set }
}
