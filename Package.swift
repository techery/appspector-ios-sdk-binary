// swift-tools-version:5.3
import PackageDescription

// TEST BRANCH, not a release: iOS only, xcframeworks from claude/project-thread-rjby2n of appspector-ios-sdk
// (E2E crypto on the themis ObjC wrapper). themis is the official 0.14.0 XCF with OpenSSL linked statically.

let package = Package(
    name: "AppSpector",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(
            name: "AppSpector",
            targets: ["AppSpectorSDK"]),
        // End-to-end encrypted SDK. themis is listed here so Xcode links and embeds it:
        // binary targets can't declare dependencies (swiftlang/swift-package-manager#4449)
        .library(
            name: "AppSpectorE2E",
            targets: ["AppSpectorSDKE2E", "themis"])
    ],
    targets: [
        .binaryTarget(name: "AppSpectorSDK", path: "SPMTest/AppSpectorSDK.xcframework"),
        .binaryTarget(name: "AppSpectorSDKE2E", path: "SPMTest/AppSpectorSDKE2E.xcframework"),
        .binaryTarget(
            name: "themis",
            url: "https://github.com/cossacklabs/themis/releases/download/0.14.0/themis.xcframework.zip",
            checksum: "182587c9070b94e552816d3cc174d64ea0f0a64d5b19483210bcf3dcac4d2658"
        )
    ]
)
