// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.
//
// Platform rationale (EMBED-1821):
// - Raised tools-version from 5.5 → 5.9 so current SPM features work on Xcode 15+ / CI Xcode 16.4.
// - Kept iOS 14 / macOS 11: library code does not need newer APIs. Raising further would
//   force web3auth-swift-sdk and other consumers to bump without a library need.

import PackageDescription

let package = Package(
    name: "SessionManager",
    platforms: [
        .iOS(.v14),
        .macOS(.v11),
    ],
    products: [
        .library(
            name: "SessionManager",
            targets: ["SessionManager"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/evgenyneu/keychain-swift.git", from: "20.0.0"),
        .package(url: "https://github.com/tkey/curvelib.swift", from: "2.0.0"),
    ],
    targets: [
        .target(
            name: "SessionManager",
            dependencies: [
                .product(name: "KeychainSwift", package: "keychain-swift"),
                .product(name: "curveSecp256k1", package: "curvelib.swift"),
            ]
        ),
        .testTarget(
            name: "SessionManagerTests",
            dependencies: ["SessionManager"]
        ),
    ],
    swiftLanguageVersions: [.v5]
)
