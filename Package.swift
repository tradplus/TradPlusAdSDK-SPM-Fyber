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
            .exact("15.18.0")
        ),
        .package(
            url: "https://github.com/inner-active/DTExchangeSDK-iOS-SPM.git",
            .exact("8.5.0")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Fyber/releases/download/15.18.0/TPFyberAdapter-15.18.0.xcframework.zip",
            checksum: "67b2678fbbd935ef4113644926656f53d9877947e117eb2ff3521cda6ec7d8bf"
        ),
    ]
)
