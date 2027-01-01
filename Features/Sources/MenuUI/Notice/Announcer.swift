//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Core
import Notices
import Observation
import UpdateFlow

// MARK: - Announcer

/// Decides what is worth a notice, and when.
@MainActor
public final class Announcer {

  // MARK: - Private Properties

  private let models: PanelModels
  private let store: any AnnouncedUpdateStore
  private let openPanel: () -> Void
  private let show: (Notice) -> Void

  // MARK: - Initializer

  public convenience init(models: PanelModels, store: any AnnouncedUpdateStore, openPanel: @escaping () -> Void) {
    self.init(models: models, store: store, openPanel: openPanel, show: NoticePresenter().show)
  }

  init(
    models: PanelModels,
    store: any AnnouncedUpdateStore,
    openPanel: @escaping () -> Void,
    show: @escaping (Notice) -> Void,
  ) {
    self.models = models
    self.store = store
    self.openPanel = openPanel
    self.show = show
  }

  // MARK: - Methods

  /// The icon in the menu bar already shows the browser’s letter, so this is only for someone who hid it.
  public func browserChanged(to browser: Browser) {
    if models.menuBarPresence.isVisible == false {
      show(.browserChanged(to: browser, models: models, action: openPanel))
    }
  }

  /// Tells about a new version once. Nothing in the menu bar does, also not for someone who sees the icon.
  ///
  /// This can be called at any time: a notice that nobody could see comes again.
  public func announceUpdate() {
    guard case let .available(version) = models.update.phase, version != store.announcedVersion
    else {
      return
    }

    if models.menuBarPresence.isPanelOpen {
      store.announcedVersion = version
    }
    else {
      let store = store
      show(.updateAvailable(
        version: version,
        style: models.appIcon.style,
        seen: { store.announcedVersion = version },
        action: openPanel,
      ))
    }
  }

  public func observeUpdates() async {
    let update = models.update

    for await _ in Observations({ update.phase }) {
      announceUpdate()
    }
  }
}
