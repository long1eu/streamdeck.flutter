// swift-tools-version: 5.9

import PackageDescription

let package = Package(
  name: "streamdeck_flutter",
  platforms: [.macOS(.v10_15)],
  products: [
    .library(
      name: "streamdeck-flutter",
      targets: ["streamdeck_flutter"]
    ),
  ],
  dependencies: [],
  targets: [
    .target(
      name: "streamdeck_flutter",
      dependencies: [],
      path: ".",
      resources: []
    ),
  ]
)