//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation

public extension Changelog {
  /// Reads `CHANGELOG.md`: a `##` heading for each version, `###` for each kind of change, and a list below it.
  init(markdown: String) {
    var releases: [Release] = []

    for line in markdown.split(separator: "\n") {
      if let title = line.text(after: "## ") {
        releases.append(Release(title: title, sections: []))
      }
      else if releases.isEmpty == false {
        releases[releases.endIndex - 1].read(line)
      }
    }

    self.init(releases: releases)
  }
}

// MARK: - Changelog.Release Extension

private extension Changelog.Release {
  mutating func read(_ line: Substring) {
    if let title = line.text(after: "### ") {
      sections.append(Changelog.Section(title: title, changes: []))
    }
    else if let change = line.text(after: "- ") {
      if sections.isEmpty {
        sections.append(Changelog.Section(title: "", changes: []))
      }

      sections[sections.endIndex - 1].changes.append(change)
    }
    else if line.hasPrefix("  "), let section = sections.indices.last, let change = sections[section].changes.indices.last {
      sections[section].changes[change] += " " + line.trimmingCharacters(in: .whitespaces)
    }
  }
}

// MARK: - Substring Extension

private extension Substring {
  func text(after prefix: String) -> String? {
    hasPrefix(prefix) ? dropFirst(prefix.count).trimmingCharacters(in: .whitespaces) : nil
  }
}
