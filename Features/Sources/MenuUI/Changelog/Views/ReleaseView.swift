import Core
import SwiftUI

struct ReleaseView: View {
  let release: Changelog.Release

  var body: some View {
    VStack(alignment: .leading, spacing: 10) {
      Text(release.title)
        .font(.title3.bold())
        .accessibilityAddTraits(.isHeader)

      ForEach(release.sections, id: \.title) { section in
        ChangeSection(section: section)
      }
    }
  }
}
