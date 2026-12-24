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
            .upToNextMinor(from: "15.21.0")
        ),
        .package(
            url: "https://github.com/inner-active/DTExchangeSDK-iOS-SPM.git",
            .exact("8.5.3")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Fyber/releases/download/15.21.0/TPFyberAdapter-15.21.0.xcframework.zip",
            checksum: "16585f3d97d063dcb7582c8479140db8a8df8c86f93d7c761d0c95ce94f692ee"
        ),
    ]
)
