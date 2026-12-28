// swift-tools-version: 5.9
//
// AnickSDK 2.3.01 — Ssakseuri 전용 배포 브랜치 `ssakseuri`
// ⚠️ 자동 생성 파일 — AnickSDK-iOS 의 scripts/gen_package_swift.sh 가 만든다. 직접 수정하지 말 것.

import PackageDescription

let package = Package(
    name: "AnickSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "AnickSDKFramework_Ssakseuri", targets: ["AnickSDKFramework_Ssakseuri"]),
    ],
    dependencies: [
        .package(url: "https://github.com/mobon/MobWithAdSDK_SPM.git", exact: "1.4.0"),
        .package(url: "https://github.com/mobon/MobWithAdMobAdapter_iOS.git", exact: "12.14.1"),
    ],
    targets: [
        .binaryTarget(
            name: "AnickSDKFrameworkBinary_Ssakseuri",
            url: "https://github.com/mobcomms/AnickSDK-Specs/releases/download/2.3.1-ssakseuri/AnickSDKFrameworkBinary_Ssakseuri.xcframework.zip",
            checksum: "daf0a2480cb96e3eeabcf9b3f9f1bbef99903132fba84172fa83161e4b9671db"
        ),
        // wrapper — static 바이너리 + 벤더 패키지 + SDK 리소스를 한 product 로 묶는다
        .target(
            name: "AnickSDKFramework_Ssakseuri",
            dependencies: [
                .target(name: "AnickSDKFrameworkBinary_Ssakseuri"),
                .product(name: "MobWithADSDK", package: "MobWithAdSDK_SPM"),
                .product(name: "MobWithAdMobAdapter", package: "MobWithAdMobAdapter_iOS"),
            ],
            resources: [
                .copy("Resources/AnickSDKFramework-Info.plist"),
                .copy("Resources/Assets.car"),
                .copy("Resources/DynamicLoading.html"),
                .copy("Resources/InterstitialLoadingFallback.html"),
                .copy("Resources/PrivacyInfo.xcprivacy"),
                .copy("Resources/eruda-LICENSE.txt"),
                .copy("Resources/eruda.js"),
            ]
        ),
    ]
)
