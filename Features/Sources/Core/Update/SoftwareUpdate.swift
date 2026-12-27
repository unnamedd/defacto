//
// This file is part of Defacto, open source under the MIT License.
// SPDX-License-Identifier: MIT
//

import Observation

// MARK: - SoftwareUpdate

/// Holds the current update step, and passes the user's answers back to whoever reported it.
@MainActor
@Observable
public final class SoftwareUpdate {

  // MARK: - Properties

  public private(set) var phase: UpdatePhase = .idle

  // MARK: - Private Properties

  /// Whether the user is waiting for the result of a check.
  private var isFollowed = false

  @ObservationIgnored private var accept: (() -> Void)?
  @ObservationIgnored private var decline: (() -> Void)?

  // MARK: - Computed Properties

  /// Whether there is something to show. A check that the user left goes on quietly.
  public var isVisible: Bool {
    switch phase {
    case .idle: false
    case .checking: isFollowed
    default: true
    }
  }

  // MARK: - Initializer

  public init() {}

  // MARK: - Methods

  /// The user wants to see what happens.
  public func follow() {
    isFollowed = true
  }

  /// The user looks at something else. A result they have seen goes away, while everything else continues.
  public func leave() {
    if phase.isResult {
      declineStep()
    }

    isFollowed = false
  }

  /// Puts “You’re all set” away once the user had time to read it. Every other step waits for the user.
  public func leaveWhenUpToDate(after delay: Duration) async {
    guard phase == .upToDate, await (try? Task.sleep(for: delay)) != nil, phase == .upToDate
    else {
      return
    }

    leave()
  }

  /// Shows a step. `accept` and `decline` run at most once, when the user answers.
  public func show(_ phase: UpdatePhase, accept: (() -> Void)? = nil, decline: (() -> Void)? = nil) {
    // “You’re all set” is only an answer for someone who is still waiting for it.
    self.phase = phase == .upToDate && isFollowed == false ? .idle : phase
    self.accept = accept
    self.decline = decline
  }

  /// Updates the current step without changing how the user can answer it.
  public func advance(to phase: UpdatePhase) {
    self.phase = phase
  }

  public func acceptStep() {
    answer(with: accept)
  }

  public func declineStep() {
    let decline = decline
    phase = .idle
    answer(with: decline)
  }
}

// MARK: - Private Methods

private extension SoftwareUpdate {
  func answer(with action: (() -> Void)?) {
    accept = nil
    decline = nil
    action?()
  }
}
