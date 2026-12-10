// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "QRUI",
  platforms: [
    .iOS(.v18),
    .tvOS(.v18),
    .watchOS(.v11),
  ],
  products: [
    .library(
      name: "QRUI",
      targets: ["QRUI"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/kvaDrug/ConsoleLog.git", from: "1.1.0")
  ],
  targets: [
    .target(
      name: "QRUI",
      dependencies: [
        "ConsoleLog"
      ],
      exclude: [
        "PreviewAssets"
      ]
    ),
    .testTarget(
      name: "QRUITests",
      dependencies: ["QRUI"],
    ),
  ]
)
