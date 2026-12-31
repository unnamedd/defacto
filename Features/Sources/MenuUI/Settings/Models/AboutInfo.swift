//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Foundation
import ReleaseNotes

/// The facts about the app shown in Settings.
public struct AboutInfo: Sendable {
  let name: String
  let version: String
  let build: String
  let systemVersion: String
  let copyright: String
  let repositoryURL: URL
  let changelog: Changelog

  public init(
    name: String,
    version: String,
    build: String,
    systemVersion: String,
    copyright: String,
    repositoryURL: URL,
    changelog: Changelog,
  ) {
    self.name = name
    self.version = version
    self.build = build
    self.systemVersion = systemVersion
    self.copyright = copyright
    self.repositoryURL = repositoryURL
    self.changelog = changelog
  }
}
