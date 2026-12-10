# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [7.0.2] - 2026-12-10

### Changed
- Removed client-side `maxSessionTimeout` clamp on `sessionTime` to match `@toruslabs/session-manager` (web assigns `sessionTime` as provided). Default remains 1 day (`86400`).

## [7.0.1] - 2026-09-24

### Fixed
- `RefreshResponse` decodes missing or null `access_token` / `refresh_token` / `session_data` as empty strings so Citadel refresh bodies that only return `session_data` succeed.

[Unreleased]: https://github.com/MetaMask/session-manager-swift/compare/7.0.2...HEAD
[7.0.2]: https://github.com/MetaMask/session-manager-swift/compare/7.0.1...7.0.2
[7.0.1]: https://github.com/MetaMask/session-manager-swift/releases/tag/7.0.1
