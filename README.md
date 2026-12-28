# AnickSDK — Ssakseuri

```swift
.package(url: "https://github.com/mobcomms/AnickSDK-Specs", exact: "2.3.1-ssakseuri")
.product(name: "AnickSDKFramework_Ssakseuri", package: "AnickSDK-Specs")
```

- 현재 버전: **2.3.01** (릴리즈: [2.3.1-ssakseuri](https://github.com/mobcomms/AnickSDK-Specs/releases/tag/2.3.1-ssakseuri))
- Xcode: Dependency Rule **Exact Version** → `2.3.1-ssakseuri` (범위 규칙은 다른 매체사 태그를 고를 수 있어 쓰지 않는다)
- 최신 배포를 계속 따라가기: `branch: "ssakseuri"`
- 연동 가이드: AnickSDK 연동 가이드 문서 참고
- dSYM 경고(Upload Symbols Failed) 대응: 앱 타깃 Run Script 에
  `"${BUILD_DIR%/Build/*}/SourcePackages/checkouts/AnickSDK-Specs/scripts/generate_missing_dsyms.sh"`
