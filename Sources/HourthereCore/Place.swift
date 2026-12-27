package import Foundation

/// Somewhere with a time of its own.
package struct Place: Codable, Hashable, Identifiable, Sendable {
  package static let longestLabel = 24

  package let id: UUID
  package let zoneName: String
  package let city: String
  /// The region and the country, as they are read.
  package let area: String
  package private(set) var label: String
  package var isInMenuBar: Bool

  package init(
    id: UUID = UUID(), zoneName: String, city: String, area: String = "", label: String = "",
    isInMenuBar: Bool = true
  ) {
    self.id = id
    self.zoneName = zoneName
    self.city = Self.clean(city, limit: 80)
    self.area = Self.clean(area, limit: 80)
    self.label = Self.clean(label, limit: Self.longestLabel)
    self.isInMenuBar = isInMenuBar
  }

  package init(from decoder: any Decoder) throws {
    let values = try decoder.container(keyedBy: CodingKeys.self)
    self.init(
      id: try values.decode(UUID.self, forKey: .id),
      zoneName: try values.decode(String.self, forKey: .zoneName),
      city: try values.decode(String.self, forKey: .city),
      area: try values.decodeIfPresent(String.self, forKey: .area) ?? "",
      label: try values.decodeIfPresent(String.self, forKey: .label) ?? "",
      isInMenuBar: try values.decodeIfPresent(Bool.self, forKey: .isInMenuBar) ?? true)
  }

  /// Absent when this version of macOS does not know the time zone.
  package var zone: TimeZone? {
    // Foundation reads a name only up to a zero, and would show the time of what comes before it.
    zoneName.contains("\0") ? nil : TimeZone(identifier: zoneName)
  }

  /// The own label, or the city when there is none.
  package var title: String {
    let own = label.trimmingCharacters(in: .whitespaces)
    return own.isEmpty ? city : own
  }

  package var hasOwnLabel: Bool { title != city }

  package var fullName: String { area.isEmpty ? city : "\(city), \(area)" }

  package func labelled(_ text: String) -> Place {
    var place = self
    place.label = Self.clean(text, limit: Self.longestLabel)
    return place
  }

  /// One line without characters that are not seen or that turn the text around.
  private static func clean(_ text: String, limit: Int) -> String {
    let joiners: Set<Unicode.Scalar> = ["\u{200D}", "\u{200C}"]
    var result = String.UnicodeScalarView()
    for scalar in text.unicodeScalars {
      switch scalar.properties.generalCategory {
      case .control, .lineSeparator, .paragraphSeparator: result.append(" ")
      case .format where !joiners.contains(scalar): continue
      default: result.append(scalar)
      }
    }
    return String(String(result).prefix(limit))
  }
}
