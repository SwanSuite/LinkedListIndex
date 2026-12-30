// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "LinkedListIndex",
    platforms: [
        .macOS(.v13),
        .iOS(.v16),
        .tvOS(.v16),
        .watchOS(.v9)
    ],
    products: [
        .library(name: "LinkedListIndex", targets: ["LinkedListIndex"])
    ],
    dependencies: [
        .package(url: "https://github.com/SwanSuite/SwanCore", from: "1.1.0"),
        .package(url: "https://github.com/SwanSuite/LinkedList", from: "1.0.0"),
        .package(url: "https://github.com/SwanSuite/Strees", from: "1.0.0")
    ],
    targets: [
        .target(
            name: "LinkedListIndex",
            dependencies: [
                .product(name: "SwanCore", package: "SwanCore"),
                .product(name: "LinkedList", package: "LinkedList"),
                .product(name: "Strees", package: "Strees")
            ],
            path: "Sources"
        ),
        .testTarget(
            name: "LinkedListIndexTests",
            dependencies: [
                "LinkedListIndex",
                .product(name: "SwanCore", package: "SwanCore"),
                .product(name: "LinkedList", package: "LinkedList"),
                .product(name: "Strees", package: "Strees")
            ],
            path: "Tests"
        )
    ]
)
