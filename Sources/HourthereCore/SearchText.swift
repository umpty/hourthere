import Foundation

/// How names are compared: without case, accents, spaces and signs. The tool that makes the list of cities uses it too.
package enum SearchText {
  private static let letters: [Character: String] = [
    "ø": "o", "ł": "l", "đ": "d", "ı": "i", "ß": "ss", "æ": "ae", "œ": "oe", "þ": "th", "ð": "d",
    "ħ": "h", "ə": "e",
  ]

  /// `St. John's` as `st` and `johns`.
  package static func words(_ text: String) -> [String] {
    if text.utf8.allSatisfy({ $0 < 128 && $0 != 39 }) {
      return text.lowercased().utf8.split(whereSeparator: { !isPlain($0) })
        .map { String(Substring($0)) }
    }
    let folded = text.folding(
      options: [.caseInsensitive, .diacriticInsensitive, .widthInsensitive], locale: nil)
    var result = [""]
    for character in folded.lowercased() where !isJoining(character) {
      if let plain = letters[character] {
        result[result.count - 1] += plain
      } else if character.isLetter || character.isNumber {
        result[result.count - 1].append(character)
      } else if result.last != "" {
        result.append("")
      }
    }
    return result.filter { !$0.isEmpty }
  }

  /// All words as one, so that `newyork` and `New-York` are the same.
  package static func key(_ text: String) -> String { words(text).joined() }

  private static func isPlain(_ byte: UInt8) -> Bool { 97...122 ~= byte || 48...57 ~= byte }

  /// Signs that belong to a word, such as the apostrophe in Sana'a.
  private static func isJoining(_ character: Character) -> Bool {
    character.unicodeScalars.allSatisfy {
      "'\u{2018}\u{2019}\u{2BB}\u{2BC}\u{2BE}\u{2BF}\u{60}\u{B4}\u{200C}\u{200D}".unicodeScalars
        .contains($0) || $0.properties.generalCategory == .nonspacingMark
    }
  }
}
