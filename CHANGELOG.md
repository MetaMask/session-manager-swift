# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed
- Raised `maxSessionTimeout` from 30 days (`30 * 86400`) to 365 days (`365 * 86400`) for parity with `@web3auth/auth` v11. Default `sessionTime` remains 1 day (`86400`).

[Unreleased]: https://github.com/MetaMask/session-manager-swift/compare/7.0.1...HEAD
