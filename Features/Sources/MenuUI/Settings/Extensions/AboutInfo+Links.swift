//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation

extension AboutInfo {
  var licenseURL: URL {
    repositoryURL.appending(path: "blob/main/LICENSE")
  }

  /// GitHub’s page to choose a form. The names of the values are the ids of the fields in
  /// `.github/ISSUE_TEMPLATE/01-problem.yml`, so that GitHub fills them in.
  var feedbackURL: URL {
    repositoryURL
      .appending(path: "issues/new/choose")
      .appending(queryItems: [
        URLQueryItem(name: "version", value: "\(version) (\(build))"),
        URLQueryItem(name: "macos", value: systemVersion),
      ])
  }
}
