import Foundation

// Makes the list of cities from the files of GeoNames:
// swift tools/cities.swift cities15000.txt admin1CodesASCII.txt > Sources/HourthereCore/CityList.swift
let leastPeople = 100_000
let leastPeopleForAliases = 750_000
let regionCountries: Set = ["US", "CA", "AU"]
let shorterNames = ["New York City": "New York"]

func rows(_ path: String) throws -> [[String]] {
  try String(contentsOfFile: path, encoding: .utf8).split(separator: "\n").map {
    $0.split(separator: "\t", omittingEmptySubsequences: false).map(String.init)
  }
}

func fold(_ text: String) -> String {
  text.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: nil)
}

func isPlain(_ text: String) -> Bool {
  text.count > 2
    && text.unicodeScalars.allSatisfy {
      CharacterSet.letters.contains($0) && $0.value < 0x250 || $0 == " " || $0 == "-"
    }
}

let regions = Dictionary(
  uniqueKeysWithValues: try rows(CommandLine.arguments[2]).map { ($0[0], $0[1]) })
let cities = try rows(CommandLine.arguments[1]).filter {
  (Int($0[14]) ?? 0) >= leastPeople || $0[7] == "PPLC"
}.sorted { ((Int($0[14]) ?? 0), $1[0]) > ((Int($1[14]) ?? 0), $0[0]) }

print(
  """
  /// Cities by the number of people in them, made by `tools/cities.swift` from GeoNames, CC BY 4.0.
  /// Each line has the name, the country, the region, the time zone and other names.
  enum CityList {
    static let text = \"\"\"
  """)
for city in cities {
  let name = shorterNames[city[1]] ?? city[1]
  let region = regionCountries.contains(city[8]) ? regions["\(city[8]).\(city[10])"] ?? "" : ""
  var known: Set = [fold(name)]
  var aliases: [String] = []
  let isLarge = (Int(city[14]) ?? 0) >= leastPeopleForAliases || city[7] == "PPLC"
  for alias in [city[2]] + (isLarge ? city[3].split(separator: ",").map(String.init) : [])
  where isPlain(alias) && known.insert(fold(alias)).inserted { aliases.append(fold(alias)) }
  print(
    "    \([name, city[8], region, city[17], aliases.joined(separator: ",")].joined(separator: ";"))"
  )
}
print(
  """
      \"\"\"
  }
  """)
