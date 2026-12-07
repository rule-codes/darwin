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
        .library(name: "Darwin Kernel", targets: ["Darwin Kernel"])
    ],
    traits: [
        .trait(name: "Loader", description: "Dynamic library loader (dyld/dlopen)")
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/apple-darwin",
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
            traits: [.trait(name: "LoaderVocabulary", condition: .when(traits: ["Loader"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/iso-9945",
            branch: "main",
            traits: ["File", "Clock"]
        ),
    ],
    targets: [
        .target(
            name: "Darwin Kernel",
            dependencies: [
                .product(name: "Apple Darwin Kernel", package: "apple-darwin"),
                .product(name: "Apple Darwin Kernel Event", package: "apple-darwin"),
                .product(name: "Apple Darwin Kernel System", package: "apple-darwin"),
                .product(name: "Apple Darwin Loader", package: "apple-darwin"),
                .product(name: "Clock", package: "clock"),
                .product(name: "Error", package: "error"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Random", package: "random"),
                .product(name: "Path", package: "path"),

                .product(name: "POSIX", package: "posix"),
                .product(name: "POSIX Kernel Descriptor", package: "posix"),
                .product(name: "POSIX Kernel Directory", package: "posix"),
                .product(name: "POSIX Kernel Environment", package: "posix"),
                .product(name: "POSIX Kernel File", package: "posix"),
                .product(name: "POSIX Kernel Identity", package: "posix"),
                .product(name: "POSIX Kernel Lock", package: "posix"),
                .product(name: "POSIX Kernel Memory", package: "posix"),
                .product(name: "POSIX Kernel Poll", package: "posix"),
                .product(name: "POSIX Kernel Process", package: "posix"),
                .product(name: "POSIX Kernel Signal", package: "posix"),
                .product(name: "POSIX Kernel Socket", package: "posix"),
                .product(name: "POSIX Kernel System", package: "posix"),
                .product(name: "POSIX Kernel Terminal", package: "posix"),
                .product(name: "POSIX Kernel Thread", package: "posix"),
                .product(name: "POSIX Loader", package: "posix"),
                .product(name: "ISO 9945 Kernel Clock", package: "iso-9945"),
                .product(name: "ISO 9945", package: "iso-9945"),
                .product(name: "ISO 9945 Kernel File", package: "iso-9945"),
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
