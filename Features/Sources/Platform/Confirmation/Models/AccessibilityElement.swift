import ApplicationServices

/// A small wrapper around the C accessibility API.
struct AccessibilityElement {
  private static let maximumDepth = 6

  private let element: AXUIElement

  init(processIdentifier: pid_t) {
    element = AXUIElementCreateApplication(processIdentifier)
  }

  private init(_ element: AXUIElement) {
    self.element = element
  }

  var windows: [AccessibilityElement] {
    elements(for: kAXWindowsAttribute)
  }

  var title: String {
    value(for: kAXTitleAttribute) as? String ?? ""
  }

  func press() -> Bool {
    AXUIElementPerformAction(element, kAXPressAction as CFString) == .success
  }

  func descendants(withRole role: String, depth: Int = 0) -> [AccessibilityElement] {
    guard depth < Self.maximumDepth
    else {
      return []
    }

    return elements(for: kAXChildrenAttribute).flatMap { child in
      child.role == role ? [child] : child.descendants(withRole: role, depth: depth + 1)
    }
  }

  private var role: String? {
    value(for: kAXRoleAttribute) as? String
  }

  private func elements(for attribute: String) -> [AccessibilityElement] {
    (value(for: attribute) as? [AXUIElement] ?? []).map { AccessibilityElement($0) }
  }

  private func value(for attribute: String) -> CFTypeRef? {
    var value: CFTypeRef?
    AXUIElementCopyAttributeValue(element, attribute as CFString, &value)
    return value
  }
}
