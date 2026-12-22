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
            .exact("15.20.1")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Fyber/releases/download/15.20.1/TPFyberAdapter-15.20.1.xcframework.zip",
            checksum: "a906c3ed94e4e4462761892f4b586fd24fa3d2060f6768c76f06168565f694ef"
        ),
    ]
)
