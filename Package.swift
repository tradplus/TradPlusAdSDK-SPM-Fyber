// swift-tools-version:5.5

import PackageDescription

let package = Package(
    name: "TradPlusFyberAdapter",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "TradPlusFyberAdapter",
            targets: ["TradPlusFyberAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .exact("15.20.0")
        ),
        .package(
            url: "https://github.com/inner-active/DTExchangeSDK-iOS-SPM.git",
            .exact("8.5.2")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusFyberAdapter",
            dependencies: [
                .target(name: "TPFyberAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "DTExchangeSDK", package: "DTExchangeSDK-iOS-SPM"),
            ],
            path: ".",
            sources: ["Sources/TradPlusFyberAdapter/TradPlusFyberAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPFyberAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Fyber/releases/download/15.20.0/TPFyberAdapter-15.20.0.xcframework.zip",
            checksum: "221f0f316a85d17837755a78f8911f64d4cf03c74a03a7c605face0ad9969782"
        ),
    ]
)
