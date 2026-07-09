// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "MenuGuard",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(name: "MenuGuard", targets: ["MenuGuard"]),
        .library(name: "MenuGuardCore", targets: ["MenuGuardCore"])
    ],
    targets: [
        .target(name: "MenuGuardCore"),
        .executableTarget(
            name: "MenuGuard",
            dependencies: ["MenuGuardCore"]
        ),
        .testTarget(
            name: "MenuGuardCoreTests",
            dependencies: ["MenuGuardCore"]
        )
    ]
)
