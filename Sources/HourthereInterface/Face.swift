package import AppKit

/// The face of the mark, with a clock as one eye. It is in the menu bar when no time is.
package enum Face {
  package static var image: NSImage {
    let image = NSImage(size: Theme.Size.icon, flipped: true) { _ in
      NSColor.black.set()
      NSBezierPath(ovalIn: CGRect(x: 1, y: 3.5, width: 5, height: 5)).fill()
      let clock = NSBezierPath(ovalIn: CGRect(x: 8.25, y: 0.75, width: 9, height: 9))
      clock.lineWidth = 1.5
      clock.stroke()
      let hands = NSBezierPath()
      hands.move(to: CGPoint(x: 12.75, y: 3))
      hands.line(to: CGPoint(x: 12.75, y: 5.5))
      hands.line(to: CGPoint(x: 14.75, y: 5.5))
      hands.lineWidth = 1.25
      hands.lineCapStyle = .round
      hands.lineJoinStyle = .round
      hands.stroke()
      NSBezierPath(
        roundedRect: CGRect(x: 2, y: 12, width: 14, height: 3.5), xRadius: 1.75, yRadius: 1.75
      ).fill()
      return true
    }
    image.isTemplate = true
    image.accessibilityDescription = "hourthere"
    return image
  }
}
