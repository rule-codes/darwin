// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "darwin",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Darwin Kernel",
            targets: ["Darwin Kernel"]
        ),
        .library(
            name: "Darwin Loader",
            targets: ["Darwin Loader"]
        ),
        .library(
            name: "Darwin System",
            targets: ["Darwin System"]
        ),
    ],
    traits: [
        .trait(name: "Loader", description: "Dynamic library loader (dyld/dlopen)")
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/darwin-standard",
            branch: "main",
            traits: [.trait(name: "Loader", condition: .when(traits: ["Loader"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/memory",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/random",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/error",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/path",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/clock",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/posix",
            branch: "main",
            traits: [.trait(name: "Loader", condition: .when(traits: ["Loader"]))]
        ),
        .package(url: "https://github.com/rule-codes/iso-9945", branch: "main"),
    ],
    targets: [
        .target(
            name: "Darwin Kernel",
            dependencies: [
                .product(name: "Darwin Kernel Standard", package: "darwin-standard"),
                .product(name: "Darwin Kernel Event Standard", package: "darwin-standard"),
                .product(name: "Clock", package: "clock"),
                .product(name: "Error", package: "error"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Random", package: "random"),
                .product(name: "Path", package: "path"),

                .product(name: "POSIX Kernel", package: "posix"),
                .product(name: "ISO 9945 Kernel", package: "iso-9945"),
                .product(name: "ISO 9945 Core", package: "iso-9945"),
                .product(name: "ISO 9945 Kernel File", package: "iso-9945"),
            ]
        ),
        .target(
            name: "Darwin Loader",
            dependencies: [
                .product(name: "Darwin Loader Standard", package: "darwin-standard"),
                .product(name: "POSIX Loader", package: "posix"),
            ]
        ),
        .target(
            name: "Darwin System",
            dependencies: [
                .product(name: "Darwin Kernel System Standard", package: "darwin-standard")
            ]
        ),

        .testTarget(
            name: "Darwin Kernel Tests",
            dependencies: [
                .target(name: "Darwin Kernel")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    let ecosystem: [SwiftSetting] = [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("Lifetimes"),
        .enableUpcomingFeature("InferIsolatedConformances"),
    ]

    let package: [SwiftSetting] = []

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem + package
}
