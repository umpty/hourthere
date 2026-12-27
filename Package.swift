// swift-tools-version: 6.4

import PackageDescription

let settings: [SwiftSetting] = [
  .treatAllWarnings(as: .error),
  .strictMemorySafety(),
  .enableUpcomingFeature("ExistentialAny"),
  .enableUpcomingFeature("ImmutableWeakCaptures"),
  .enableUpcomingFeature("InferIsolatedConformances"),
  .enableUpcomingFeature("InternalImportsByDefault"),
  .enableUpcomingFeature("MemberImportVisibility"),
  .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
]
let interfaceSettings = settings + [.defaultIsolation(MainActor.self)]

let package = Package(
  name: "hourthere",
  platforms: [.macOS(.v15)],
  products: [
    .executable(
      name: "hourthere",
      targets: ["HourthereApp"]
    )
  ],
  targets: [
    .target(
      name: "HourthereCore",
      swiftSettings: settings
    ),
    .target(
      name: "HourthereInterface",
      dependencies: ["HourthereCore"],
      swiftSettings: interfaceSettings
    ),
    .target(
      name: "HourthereSystem",
      dependencies: ["HourthereCore", "HourthereInterface"],
      swiftSettings: interfaceSettings
    ),
    .executableTarget(
      name: "HourthereApp",
      dependencies: ["HourthereCore", "HourthereInterface", "HourthereSystem"],
      swiftSettings: interfaceSettings
    ),
    .testTarget(
      name: "HourthereCoreTests",
      dependencies: ["HourthereCore"],
      swiftSettings: settings
    ),
    .testTarget(
      name: "HourthereInterfaceTests",
      dependencies: ["HourthereCore", "HourthereInterface"],
      swiftSettings: interfaceSettings
    ),
    .testTarget(
      name: "HourthereSystemTests",
      dependencies: ["HourthereCore", "HourthereSystem", "HourthereApp"],
      swiftSettings: interfaceSettings
    ),
  ],
  swiftLanguageModes: [.v6]
)
