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

let package = Package(
  name: "hourthere",
  platforms: [.macOS(.v15)],
  products: [
    .library(
      name: "Hourthere",
      targets: ["Hourthere"]
    ),
    .executable(
      name: "hourthere",
      targets: ["HourthereCLI"]
    ),
  ],
  dependencies: [
    .package(url: "https://github.com/apple/swift-argument-parser", from: "1.8.2"),
    .package(url: "https://github.com/apple/swift-system", from: "1.9.1"),
  ],
  targets: [
    .target(
      name: "Hourthere",
      swiftSettings: settings
    ),
    .executableTarget(
      name: "HourthereCLI",
      dependencies: [
        "Hourthere",
        .product(name: "ArgumentParser", package: "swift-argument-parser"),
        .product(name: "SystemPackage", package: "swift-system"),
      ],
      swiftSettings: settings
    ),
    .testTarget(
      name: "HourthereTests",
      dependencies: ["Hourthere"],
      swiftSettings: settings
    ),
    .testTarget(
      name: "HourthereCLITests",
      dependencies: ["HourthereCLI"],
      swiftSettings: settings
    ),
  ],
  swiftLanguageModes: [.v6]
)
