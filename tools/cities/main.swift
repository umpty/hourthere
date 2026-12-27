import Foundation

// Makes the list of cities from the files of GeoNames. CONTRIBUTING.md has the command.
let leastPeople = 100_000
let leastPeopleOfRegionCapitals = 15_000
/// In these countries a city is named with its region, so smaller ones are asked for by name.
let regionCountries: Set = ["US", "CA", "AU"]
let leastPeopleInRegionCountries = 50_000
let shorterNames = ["New York City": "New York"]
let regionCodes = [
  "CA.01": "AB", "CA.02": "BC", "CA.03": "MB", "CA.04": "NB", "CA.05": "NL", "CA.07": "NS",
  "CA.08": "ON", "CA.09": "PE", "CA.10": "QC", "CA.11": "SK", "CA.12": "YT", "CA.13": "NT",
  "CA.14": "NU", "AU.01": "ACT", "AU.02": "NSW", "AU.03": "NT", "AU.04": "QLD", "AU.05": "SA",
  "AU.06": "TAS", "AU.07": "VIC", "AU.08": "WA",
]

func rows(_ path: String) throws -> [[String]] {
  try String(contentsOfFile: path, encoding: .utf8).split(separator: "\n").map {
    $0.split(separator: "\t", omittingEmptySubsequences: false).map(String.init)
  }
}

struct City {
  let name: String
  let country: String
  let regionID: String
  let zone: String
  let others: [String]
  let people: Int
}

let regions = Dictionary(
  uniqueKeysWithValues: try rows(CommandLine.arguments[2]).map { ($0[0], $0[1]) })
let cities = try rows(CommandLine.arguments[1]).compactMap { row -> City? in
  let people = Int(row[14]) ?? 0
  let least =
    row[7] == "PPLA"
    ? leastPeopleOfRegionCapitals
    : regionCountries.contains(row[8]) ? leastPeopleInRegionCountries : leastPeople
  guard row[7] == "PPLC" || people >= least else { return nil }
  let id = "\(row[8]).\(row[10])"
  let name = shorterNames[row[1]] ?? row[1]
  return City(
    name: name, country: row[8], regionID: id, zone: row[17],
    others: [row[1], row[2]] + row[3].split(separator: ",").map(String.init), people: people)
}.sorted { ($0.people, $1.name) > ($1.people, $0.name) }

var count: [String: Int] = [:]
for city in cities { count["\(city.name);\(city.country)", default: 0] += 1 }

print(
  """
  /// Cities by the number of people in them, made by `tools/cities` from GeoNames, CC BY 4.0.
  /// Each line has the name, the country, the region, its code, the time zone and other names. A region with a dash is only
  /// there to search for.
  enum CityList {
    static let text = \"\"\"
  """)
for city in cities {
  let isShown =
    regionCountries.contains(city.country) || (count["\(city.name);\(city.country)"] ?? 0) > 1
  let region = regions[city.regionID] ?? ""
  let code =
    city.country == "US" ? String(city.regionID.dropFirst(3)) : regionCodes[city.regionID] ?? ""
  var known: Set = [SearchText.key(city.name), ""]
  let others = city.others.map(SearchText.key).filter { $0.count > 1 && known.insert($0).inserted }
  let parts = [
    city.name, city.country, (isShown || region.isEmpty ? "" : "-") + region, code, city.zone,
    others.joined(separator: ","),
  ]
  print("    \(parts.joined(separator: ";"))")
}
print(
  """
      \"\"\"
  }
  """)
