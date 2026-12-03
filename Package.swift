// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "dublincore-org-dcmi-terms",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Dublin Core", targets: ["Dublin Core"]),
        .library(
            name: "Dublin Core Foundation Integration",
            targets: ["Dublin Core Foundation Integration"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
    ],
    targets: [
        .target(
            name: "Dublin Core",
            dependencies: [
                .product(name: "RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .target(
            name: "Dublin Core Foundation Integration",
            dependencies: [
                .target(name: "Dublin Core"),
                .product(name: "RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "RFC 5322 Foundation Integration", package: "ietf-rfc-5322"),
                .product(name: "RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .testTarget(
            name: "Dublin Core Tests",
            dependencies: [
                .target(name: "Dublin Core"),
                .product(name: "RFC 5322", package: "ietf-rfc-5322"),
            ]
        ),
        .testTarget(
            name: "Dublin Core Foundation Integration Tests",
            dependencies: [
                .target(name: "Dublin Core"),
                .target(name: "Dublin Core Foundation Integration"),
                .product(name: "RFC 5322", package: "ietf-rfc-5322"),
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
