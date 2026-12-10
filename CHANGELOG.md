# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed
- Raised `swift-tools-version` from 5.5 to 5.9 so SPM matches Xcode 15+ / CI Xcode 16.4 ([EMBED-1821](https://consensyssoftware.atlassian.net/browse/EMBED-1821)).
- Aligned podspec `swift_version` to `5.9`. Kept iOS 14 and macOS 11 minima (library APIs do not require a bump; raising them would force consumer apps).
- Pointed CocoaPods `homepage` / `source` and README install URLs at `MetaMask/session-manager-swift`.
- Hardened CI: SHA-pinned actions, pinned `macos-15` + Xcode 16.4, SwiftLint `--strict`, CodeQL for Swift.
- Added Dependabot (swift, github-actions), CODEOWNERS, and a tag-triggered CocoaPods trunk workflow (`COCOAPODS_TRUNK_TOKEN`).
- Regenerated `Package.resolved` (SPM v2 format). KeychainSwift remains `from: "20.0.0"` and `tkey/curvelib.swift` remains `from: "2.0.0"`.
- Example: `SWIFT_VERSION` 4.0 → 5.0; Example app iOS 15 (current Xcode SDKs no longer compile iOS 14 targets). Stopped committing `Example/Pods` (run `pod install` in `Example/`). The **library** remains iOS 14 / macOS 11.

## [7.0.2] - 2026-12-10

### Changed
- Removed client-side `maxSessionTimeout` clamp on `sessionTime` to match `@toruslabs/session-manager` (web assigns `sessionTime` as provided). Default remains 1 day (`86400`).

## [7.0.1] - 2026-09-24

### Fixed
- `RefreshResponse` decodes missing or null `access_token` / `refresh_token` / `session_data` as empty strings so Citadel refresh bodies that only return `session_data` succeed.

[Unreleased]: https://github.com/MetaMask/session-manager-swift/compare/7.0.2...HEAD
[7.0.2]: https://github.com/MetaMask/session-manager-swift/compare/7.0.1...7.0.2
[7.0.1]: https://github.com/MetaMask/session-manager-swift/releases/tag/7.0.1
