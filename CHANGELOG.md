# Changelog

All notable changes to flupos are recorded here. Format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Fixed
- Fresh clones could not be analyzed or built because `lib/firebase_options.dart` and `android/app/google-services.json` are not committed. Added placeholder templates `lib/firebase_options.example.dart` and `android/app/google-services.example.json`, and documented generating the real files.
- README clone URL pointed to the upstream repository.

### Changed
- Product name shown on every platform, in the app and on receipts is now **flupos**.
- App name, receipt header and receipt subheader can be set at build time with `APP_NAME`, `RECEIPT_HEADER` and `RECEIPT_SUBHEADER`. Receipts no longer print the upstream repository URL.
- README rewritten as product documentation; added docs guides, CONTRIBUTING and SECURITY.

## [3.1.0] - 2026-05-06

Upstream Flutter POS 3.1.0: Riverpod Notifier/State migration, thermal printer support, agent guideline docs.
