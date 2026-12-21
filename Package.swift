// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "colorimetry",
    products: [
        .library(name: "Colorimetry", targets: ["Colorimetry"])
    ],
    targets: [
        .target(name: "Colorimetry"),
        .testTarget(name: "ColorimetryTests", dependencies: ["Colorimetry"]),
    ]
)
