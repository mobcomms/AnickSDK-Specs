// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "AnickSDK",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "AnickSDKFramework",
            targets: ["AnickSDKFramework"]
        ),
        .library(
            name: "AnickSDKFramework_Happypoint",
            targets: ["AnickSDKFramework_Happypoint"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/bytedance/AdsGlobalPackage", exact: "8.4.0-release.7"),
    ],
    targets: [
        .binaryTarget(
            name: "AnickSDKFramework",
            url: "https://github.com/mobcomms/AnickSDK-Specs/releases/download/2.0.16-happypoint/AnickSDKFramework.xcframework.zip",
            checksum: "ca5b1172a81b5b83fa5c5b2b72051731827dba9b0b192d6ab3ad8cd90db75a44"
        ),
        .binaryTarget(
            name: "AnickSDKFrameworkBinary_Happypoint",
            url: "https://github.com/mobcomms/AnickSDK-Specs/releases/download/2.0.16-happypoint/AnickSDKFramework_happypoint.xcframework.zip",
            checksum: "20bb6197d5a24cf96f2db23138dec547795d216a70c89019fd952b643e70fce6"
        ),
        .target(
            name: "AnickSDKFramework_Happypoint",
            dependencies: [
                .target(name: "AnickSDKFrameworkBinary_Happypoint"),
                .product(name: "AdsGlobalPackage", package: "AdsGlobalPackage"),
            ],
            resources: [.process("Resources")]
        ),
    ]
)
