import AppKit
import SwiftUI

/// Every size and duration of the interface. Colours are those of the system.
enum Theme {
  enum Space {
    static let tiny: CGFloat = 4
    static let small: CGFloat = 8
    static let medium: CGFloat = 12
    static let large: CGFloat = 16
  }

  enum Size {
    static let panel: CGFloat = 344
    /// With seconds, or with AM and PM.
    static let widePanel: CGFloat = 416
    static let dayColumn: CGFloat = 16
    static let control: CGFloat = 24
    static let row: CGFloat = 48
    /// More places than this scroll.
    static let mostRows = 8
    static let settings = CGSize(width: 600, height: 320)
    static let leadColumn: CGFloat = 112
    static let labelColumn: CGFloat = 128
    static let switchColumn: CGFloat = 72
    static let adder = CGSize(width: 320, height: 320)
    static let shortcut: CGFloat = 128
    static let result: CGFloat = 40
    static let menuBarMark: CGFloat = 9
    static let stand = CGSize(width: 2, height: 1)
    static let icon = CGSize(width: 18, height: 16)
  }

  enum Face {
    static let title = Font.system(size: 13, weight: .medium)
    static let detail = Font.system(size: 11)
    static let time = Font.system(size: 20).monospacedDigit()
    static let small = Font.system(size: 13).monospacedDigit()
  }

  enum Duration {
    static let copied = Swift.Duration.milliseconds(1200)
    static let attempt = Swift.Duration.milliseconds(50)
  }
}
