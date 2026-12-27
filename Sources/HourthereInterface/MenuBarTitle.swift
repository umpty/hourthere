package import AppKit
package import HourthereCore

extension MenuBarText {
  /// The text in the size of the menu bar, with the marks small and high. It has no colour, so that macOS chooses the one
  /// that is seen on the menu bar of this moment.
  package var attributed: NSAttributedString {
    let size = NSFont.menuBarFont(ofSize: 0).pointSize
    let words = NSFont.monospacedDigitSystemFont(ofSize: size, weight: .regular)
    let mark = NSFont.monospacedDigitSystemFont(ofSize: Theme.Size.menuBarMark, weight: .medium)
    let result = NSMutableAttributedString()
    for piece in pieces {
      result.append(
        NSAttributedString(
          string: piece.text,
          attributes: piece.isMark
            ? [.font: mark, .baselineOffset: words.capHeight - mark.capHeight] : [.font: words]))
    }
    return result
  }
}
