//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import DesignSystem
import MenuBar
import SwiftUI

struct UpdateCard: View {
  /// The last step there was something to say about, so that the card doesn’t change while it closes.
  @State private var phase: UpdatePhase

  private let version: String
  private let update: SoftwareUpdate
  private let checkForUpdates: () -> Void

  init(version: String, update: SoftwareUpdate, checkForUpdates: @escaping () -> Void) {
    _phase = State(initialValue: update.phase)
    self.version = version
    self.update = update
    self.checkForUpdates = checkForUpdates
  }

  var body: some View {
    let message = UpdateMessage(phase: phase, currentVersion: version)

    Card(header: CardHeader(title: "Software Update", close: close)) {
      UpdateHeadline(message: message)

      if message.isInProgress {
        ProgressView(value: message.progress)
          .progressViewStyle(AccentBarStyle())
      }

      if let action = UpdateAction(phase: phase) {
        UpdateActionButton(action: action, update: update, checkForUpdates: checkForUpdates)
      }
    }
    .onChange(of: update.phase) { _, phase in
      if phase != .idle {
        withAnimation(.smooth(duration: 0.3)) {
          self.phase = phase
        }
      }
    }
    .task(id: update.phase) {
      await update.leaveWhenUpToDate(after: .reading)
    }
  }

  private var close: (() -> Void)? {
    guard phase.isClosable
    else {
      return nil
    }

    return update.declineStep
  }
}
