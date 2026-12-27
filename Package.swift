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
        .library(name: "Dublincore DCMI Terms", targets: ["Dublincore DCMI Terms"]),
        .library(
            name: "Dublincore DCMI Terms Foundation Integration",
            targets: ["Dublincore DCMI Terms Foundation Integration"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc-5322", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "Dublincore DCMI Terms",
            dependencies: [
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "Dublincore DCMI Terms Foundation Integration",
            dependencies: [
                .target(name: "Dublincore DCMI Terms"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5322 Foundation Integration", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
            ]
        ),
        .testTarget(
            name: "Dublincore DCMI Terms Tests",
            dependencies: [
                .target(name: "Dublincore DCMI Terms"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
            ]
        ),
        .testTarget(
            name: "Dublincore DCMI Terms Foundation Integration Tests",
            dependencies: [
                .target(name: "Dublincore DCMI Terms"),
                .target(name: "Dublincore DCMI Terms Foundation Integration"),
                .product(name: "IETF RFC 5322", package: "ietf-rfc-5322"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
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
