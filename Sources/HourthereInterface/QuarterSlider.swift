import AppKit
import SwiftUI

/// A slider over one day that moves by quarters of an hour, also with the arrow keys and past midnight.
struct QuarterSlider: NSViewRepresentable {
  @Binding var value: Double
  let last: Double
  let spoken: String
  let move: (Int) -> Void

  func makeCoordinator() -> Coordinator { Coordinator(self) }

  func makeNSView(context: Context) -> SteppingSlider {
    let slider = SteppingSlider(
      value: value, minValue: 0, maxValue: last, target: context.coordinator,
      action: #selector(Coordinator.changed))
    slider.isContinuous = true
    slider.setAccessibilityLabel("Time here")
    return slider
  }

  func updateNSView(_ slider: SteppingSlider, context: Context) {
    context.coordinator.parent = self
    slider.maxValue = last
    if slider.doubleValue != value { slider.doubleValue = value }
    slider.move = move
    slider.setAccessibilityValueDescription(spoken)
  }

  final class Coordinator: NSObject {
    var parent: QuarterSlider

    init(_ parent: QuarterSlider) { self.parent = parent }

    @objc func changed(_ slider: NSSlider) { parent.value = slider.doubleValue }
  }
}

final class SteppingSlider: NSSlider {
  var move: (Int) -> Void = { _ in }

  override func keyDown(with event: NSEvent) {
    guard let count = event.quarters else { return super.keyDown(with: event) }
    move(count)
  }

  override func accessibilityPerformIncrement() -> Bool {
    move(1)
    return true
  }

  override func accessibilityPerformDecrement() -> Bool {
    move(-1)
    return true
  }
}

extension NSEvent {
  private static let hour = 4

  /// The quarters that an arrow key moves the time by, and with shift the hours.
  var quarters: Int? {
    guard modifierFlags.isDisjoint(with: [.command, .option, .control]) else { return nil }
    let size = modifierFlags.contains(.shift) ? Self.hour : 1
    switch specialKey {
    case .rightArrow?: return size
    case .leftArrow?: return -size
    default: return nil
    }
  }
}
