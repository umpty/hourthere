/// Names that are not in the data of cities and countries.
enum OtherNames {
  /// What people call a country next to its name, or a part of it that is a region in the data.
  static let countries: [String: [String]] = [
    "GB": ["UK", "Great Britain", "Britain", "United Kingdom"],
    "US": ["USA", "America", "United States of America"],
    "CN": ["China", "PRC"], "AE": ["UAE", "Emirates"], "NL": ["Holland", "The Netherlands"],
    "KR": ["Korea"],
    "KP": ["DPRK"], "RU": ["Russian Federation"], "TR": ["Turkey"], "CZ": ["Czech Republic"],
    "CI": ["Ivory Coast"], "MM": ["Burma"], "SZ": ["Swaziland"], "MK": ["Macedonia"],
    "CV": ["Cape Verde"], "TL": ["East Timor"], "CD": ["Congo", "DRC", "DR Congo", "Zaire"],
    "CG": ["Republic of the Congo"], "VA": ["Vatican"], "BA": ["Bosnia"], "PS": ["Palestine"],
    "HK": ["Hong Kong"], "MO": ["Macao", "Macau"], "SA": ["KSA"], "ZA": ["RSA"], "PF": ["Tahiti"],
    "IE": ["Eire"], "CH": ["Schweiz", "Suisse", "Svizzera"], "LK": ["Ceylon"], "IR": ["Persia"],
  ]

  /// What nearly everybody means who types it, although a city elsewhere is written almost the same.
  static let meant = ["bali": "denpasar"]

  /// Old names that macOS still lists. Under them the city itself is meant, which has a new one.
  static let formerZones: Set = [
    "America/Godthab", "Asia/Calcutta", "Asia/Katmandu", "Asia/Rangoon", "Europe/Kiev",
    "Europe/Uzhgorod", "Europe/Zaporozhye",
  ]

  /// Short names of times, with the zones that use them. The first is what most people mean.
  static let times: [String: [String]] = [
    "acdt": ["Australia/Adelaide"], "acst": ["Australia/Adelaide", "Australia/Darwin"],
    "adt": ["America/Halifax"], "aedt": ["Australia/Sydney"],
    "aest": ["Australia/Sydney", "Australia/Brisbane"], "akdt": ["America/Anchorage"],
    "akst": ["America/Anchorage"], "art": ["America/Argentina/Buenos_Aires"],
    "ast": ["America/Halifax", "America/Puerto_Rico", "Asia/Riyadh"], "awst": ["Australia/Perth"],
    "brt": ["America/Sao_Paulo"], "bst": ["Europe/London", "Asia/Dhaka"],
    "cat": ["Africa/Maputo", "Africa/Harare"], "cdt": ["America/Chicago"],
    "cest": ["Europe/Berlin", "Europe/Paris", "Europe/Madrid", "Europe/Rome", "Europe/Amsterdam"],
    "cet": ["Europe/Berlin", "Europe/Paris", "Europe/Madrid", "Europe/Rome", "Europe/Amsterdam"],
    "clst": ["America/Santiago"], "clt": ["America/Santiago"], "cot": ["America/Bogota"],
    "cst": ["America/Chicago", "Asia/Shanghai"], "eat": ["Africa/Nairobi"],
    "edt": ["America/New_York"], "eest": ["Europe/Athens", "Europe/Kyiv", "Europe/Helsinki"],
    "eet": ["Europe/Athens", "Europe/Kyiv", "Europe/Helsinki"],
    "est": ["America/New_York", "America/Panama"], "gst": ["Asia/Dubai"],
    "hkt": ["Asia/Hong_Kong"], "hst": ["Pacific/Honolulu"], "ict": ["Asia/Bangkok"],
    "idt": ["Asia/Jerusalem"], "irst": ["Asia/Tehran"],
    "ist": ["Asia/Kolkata", "Europe/Dublin", "Asia/Jerusalem"], "jst": ["Asia/Tokyo"],
    "kst": ["Asia/Seoul"], "mdt": ["America/Denver"], "msk": ["Europe/Moscow"],
    "mst": ["America/Denver", "America/Phoenix"], "myt": ["Asia/Kuala_Lumpur"],
    "ndt": ["America/St_Johns"], "npt": ["Asia/Kathmandu"], "nst": ["America/St_Johns"],
    "nzdt": ["Pacific/Auckland"], "nzst": ["Pacific/Auckland"], "pdt": ["America/Los_Angeles"],
    "pet": ["America/Lima"], "pht": ["Asia/Manila"], "pkt": ["Asia/Karachi"],
    "pst": ["America/Los_Angeles", "Asia/Manila"], "sast": ["Africa/Johannesburg"],
    "sgt": ["Asia/Singapore"], "trt": ["Europe/Istanbul"], "wat": ["Africa/Lagos"],
    "west": ["Europe/Lisbon"], "wet": ["Europe/Lisbon"], "wib": ["Asia/Jakarta"],
    "wit": ["Asia/Jayapura"], "wita": ["Asia/Makassar"],
  ]
}
