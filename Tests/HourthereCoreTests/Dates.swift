import Foundation
import Testing

@testable import HourthereCore

func moment(_ text: String) throws -> Date { try Date(text, strategy: .iso8601) }

func zone(_ name: String) throws -> TimeZone { try #require(TimeZone(identifier: name)) }

let british = Locale(identifier: "en_GB")
let american = Locale(identifier: "en_US")
let everyday = ClockStyle(hours: .twentyFour, locale: british)
