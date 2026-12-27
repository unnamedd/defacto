/// The words and symbol for each update step.
struct UpdateMessage {
  let symbol: Symbol
  let title: String
  let detail: String
  var isInProgress = false
  var progress: Double?
}
