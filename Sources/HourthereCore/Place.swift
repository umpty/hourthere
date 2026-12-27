package import Foundation

/// Somewhere with a time of its own.
package struct Place: Codable, Hashable, Identifiable, Sendable {
  /// What stands before the time in the menu bar.
  package enum Lead: String, Codable, Sendable, CaseIterable {
    case name
    case own
    case nothing
  }

  package static let longestLabel = 24

  package let id: UUID
  package let zoneName: String
  package let city: String
  /// The region and the country, as they are read.
  package let area: String
  package private(set) var lead: Lead
  /// The own text. It is kept while another lead is chosen.
  package private(set) var label: String
  package var isInMenuBar: Bool

  package init(
    id: UUID = UUID(), zoneName: String, city: String, area: String = "", lead: Lead? = nil,
    label: String = "", isInMenuBar: Bool = true
  ) {
    self.id = id
    self.zoneName = zoneName
    self.city = Self.clean(city, limit: 80)
    self.area = Self.clean(area, limit: 80)
    self.label = Self.clean(label, limit: Self.longestLabel)
    // Before there was a choice, an own label stood there when there was one.
    self.lead = lead ?? (self.label.trimmingCharacters(in: .whitespaces).isEmpty ? .name : .own)
    self.isInMenuBar = isInMenuBar
  }

  package init(from decoder: any Decoder) throws {
    let values = try decoder.container(keyedBy: CodingKeys.self)
    self.init(
      id: try values.decode(UUID.self, forKey: .id),
      zoneName: try values.decode(String.self, forKey: .zoneName),
      city: try values.decode(String.self, forKey: .city),
      area: try values.decodeIfPresent(String.self, forKey: .area) ?? "",
      lead: (try? values.decodeIfPresent(String.self, forKey: .lead)).flatMap { $0 }
        .flatMap(Lead.init),
      label: try values.decodeIfPresent(String.self, forKey: .label) ?? "",
      isInMenuBar: try values.decodeIfPresent(Bool.self, forKey: .isInMenuBar) ?? true)
  }

  /// Absent when this version of macOS does not know the time zone.
  package var zone: TimeZone? {
    // Foundation reads a name only up to a zero, and would show the time of what comes before it.
    zoneName.contains("\0") ? nil : TimeZone(identifier: zoneName)
  }

  private var ownText: String? {
    let text = label.trimmingCharacters(in: .whitespaces)
    return lead == .own && !text.isEmpty ? text : nil
  }

  /// The own text, or the city when there is none. Something always says which clock it is.
  package var title: String { ownText ?? city }

  package var hasOwnLabel: Bool { title != city }

  /// What stands before the time in the menu bar, or nothing. An own text that is empty is nothing too.
  package var menuBarLead: String? { lead == .name ? city : ownText }

  /// The own text and the city, for the ear.
  package var spokenName: String { hasOwnLabel ? "\(title), \(city)" : city }

  package var fullName: String { area.isEmpty ? city : "\(city), \(area)" }

  package func labelled(_ text: String) -> Place {
    var place = self
    place.lead = .own
    place.label = Self.clean(text, limit: Self.longestLabel)
    return place
  }

  package func leading(with lead: Lead) -> Place {
    var place = self
    place.lead = lead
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
