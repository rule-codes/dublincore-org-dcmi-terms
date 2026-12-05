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
        .library(name: "Dublin Core DCMI Terms", targets: ["Dublin Core DCMI Terms"]),
        .library(
            name: "Dublin Core DCMI Terms Foundation Integration",
            targets: ["Dublin Core DCMI Terms Foundation Integration"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
    ],
    targets: [
        .target(
            name: "Dublin Core DCMI Terms",
            dependencies: [
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .target(
            name: "Dublin Core DCMI Terms Foundation Integration",
            dependencies: [
                .target(name: "Dublin Core DCMI Terms"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5322 Foundation Integration", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .testTarget(
            name: "Dublin Core DCMI Terms Tests",
            dependencies: [
                .target(name: "Dublin Core DCMI Terms"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
            ]
        ),
        .testTarget(
            name: "Dublin Core DCMI Terms Foundation Integration Tests",
            dependencies: [
                .target(name: "Dublin Core DCMI Terms"),
                .target(name: "Dublin Core DCMI Terms Foundation Integration"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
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
