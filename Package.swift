// swift-tools-version: 5.9
//
// AnickSDK 2.3.01 — HPoint 전용 배포 브랜치 `hpoint`
// ⚠️ 자동 생성 파일 — AnickSDK-iOS 의 scripts/gen_package_swift.sh 가 만든다. 직접 수정하지 말 것.

import PackageDescription

let package = Package(
    name: "AnickSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "AnickSDKFramework_HPoint", targets: ["AnickSDKFramework_HPoint"]),
    ],
    dependencies: [
        .package(url: "https://github.com/mobon/MobWithAdSDK_SPM.git", exact: "1.4.0"),
        .package(url: "https://github.com/mobon/MobWithAdMobAdapter_iOS.git", exact: "12.14.1"),
    ],
    targets: [
        .binaryTarget(
            name: "AnickSDKFrameworkBinary_HPoint",
            url: "https://github.com/mobcomms/AnickSDK-Specs/releases/download/2.3.1-hpoint/AnickSDKFrameworkBinary_HPoint.xcframework.zip",
            checksum: "e5e4c0c5616ed73d27c671c367e389feb7010f0cd1b1be466d891582d26a8be2"
        ),
        // wrapper — static 바이너리 + 벤더 패키지 + SDK 리소스를 한 product 로 묶는다
        .target(
            name: "AnickSDKFramework_HPoint",
            dependencies: [
                .target(name: "AnickSDKFrameworkBinary_HPoint"),
                .product(name: "MobWithADSDK", package: "MobWithAdSDK_SPM"),
                .product(name: "MobWithAdMobAdapter", package: "MobWithAdMobAdapter_iOS"),
            ],
            resources: [
                .copy("Resources/AnickSDKFramework-Info.plist"),
                .copy("Resources/Assets.car"),
                .copy("Resources/DynamicLoading.html"),
                .copy("Resources/InterstitialLoadingFallback.html"),
                .copy("Resources/Pretendard-Bold.otf"),
                .copy("Resources/Pretendard-Medium.otf"),
                .copy("Resources/Pretendard-Regular.otf"),
                .copy("Resources/PrivacyInfo.xcprivacy"),
                .copy("Resources/SpoqaHanSansNeo-Bold.otf"),
                .copy("Resources/SpoqaHanSansNeo-Regular.otf"),
                .copy("Resources/eruda-LICENSE.txt"),
                .copy("Resources/eruda.js"),
            ]
        ),
    ]
)
