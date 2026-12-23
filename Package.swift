// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "iso-9075-11",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ISO 9075-11", targets: ["ISO 9075-11"]),
        .library(name: "ISO 9075-11 Test Support", targets: ["ISO 9075-11 Test Support"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iso-9075", branch: "main")
    ],
    targets: [
        .target(
            name: "ISO 9075-11",
            dependencies: [
                .product(name: "ISO 9075 Information Schema", package: "iso-9075")
            ]
        ),
        .target(
            name: "ISO 9075-11 Test Support",
            dependencies: [
                .target(name: "ISO 9075-11"),
                .product(name: "ISO 9075 Test Support", package: "iso-9075"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "ISO 9075-11 Tests",
            dependencies: [
                .target(name: "ISO 9075-11"),
                .target(name: "ISO 9075-11 Test Support"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
