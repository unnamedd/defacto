//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import AppSettings
import Core

extension AboutSection where Links == AboutLinks {
  init(info: AboutInfo, style: IconStyle, showChangelog: @escaping () -> Void) {
    self.init(
      picture: style.artwork,
      name: info.name,
      version: info.version,
      build: info.build,
      copyright: info.copyright,
      showChangelog: showChangelog,
    ) {
      AboutLinks(info: info)
    }
  }
}
