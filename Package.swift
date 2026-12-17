// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "AppSpector",
    platforms: [
        .iOS("15.0"), .tvOS("15.0"), .macOS("12.0")
    ],
    products: [
        .library(
            name: "AppSpector",
            targets: ["AppSpectorSDK", "AppSpectorTVSDK", "AppSpectorOSXSDK"]),
        // End-to-end encrypted SDK. themis is listed here so Xcode links and embeds it:
        // binary targets can't declare dependencies (swiftlang/swift-package-manager#4449)
        .library(
            name: "AppSpectorE2E",
            targets: ["AppSpectorSDKE2E", "themis"])
    ],
    targets: [
        .binaryTarget(
            name: "AppSpectorSDK",
            url: "https://github.com/techery/appspector-ios-sdk-binary/releases/download/1.5.1/AppSpectorSDK.xcframework.zip",
            checksum: "1e138290fcce75e40b08a78966ec0724569ba3ece98320fa44fa747b1225e278"
        ),
        .binaryTarget(
            name: "AppSpectorSDKE2E",
            url: "https://github.com/techery/appspector-ios-sdk-binary/releases/download/1.5.1/AppSpectorSDKE2E.xcframework.zip",
            checksum: "f1baaca4fb3285c3fa020aa08f7f53ba133f4ea26ee4767f3f822571fdcb05e9"
        ),
        .binaryTarget(
            name: "AppSpectorTVSDK",
            url: "https://github.com/techery/appspector-ios-sdk-binary/releases/download/1.5.1/AppSpectorTVSDK.xcframework.zip",
            checksum: "cc50ae52342fb34dd18aaa9debd53cdd3546f4b1ffcbcfd7c1beeeb9053934fe"
        ),
        .binaryTarget(
            name: "AppSpectorOSXSDK",
            url: "https://github.com/techery/appspector-ios-sdk-binary/releases/download/1.5.1/AppSpectorOSXSDK.xcframework.zip",
            checksum: "d9b7937c0d4acb10c887cec5bf386ced5a1a9740e5162e7a41e8f6baac61bfb8"
        ),
        .binaryTarget(
            name: "themis",
            url: "https://github.com/cossacklabs/themis/releases/download/0.14.0/themis.xcframework.zip",
            checksum: "182587c9070b94e552816d3cc174d64ea0f0a64d5b19483210bcf3dcac4d2658"
        )
    ]
)
