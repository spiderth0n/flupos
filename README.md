# flupos

[![License: MIT](https://img.shields.io/badge/license-MIT-orange)](./LICENSE)
[![Made with Flutter](https://img.shields.io/badge/made%20with-Flutter-blue)](https://flutter.dev/)

**An offline-first point-of-sale app you can deploy, white-label and extend.**
flupos runs on Android, iOS, Windows, macOS, Linux and the web from one Flutter codebase. It keeps selling when the internet drops, syncs to your own Firebase project when it returns, and prints receipts on ESC/POS thermal printers.

<p align="left">
  <img src="docs/screenshoot_2.jpeg" alt="POS screen" height="350">
  <img src="docs/screenshoot_1.jpeg" alt="Products screen" height="350">
  <img src="docs/screenshoot_3.jpeg" alt="Transactions screen" height="350">
  <img src="docs/screenshoot_4.jpeg" alt="Transaction detail" height="350">
  <img src="docs/screenshoot_5.jpeg" alt="Account screen" height="350">
</p>

## Who it's for

- **Shops and small businesses** that want a POS they own and host in their own Firebase project.
- **Agencies and freelancers** who deliver branded POS apps to clients without starting from scratch.
- **Flutter teams** who want a production-shaped Clean Architecture codebase with offline sync already solved.

## Features

- **Sales**: cart-based checkout, payment amount and change, customer name, transaction history and detail.
- **Products**: create, edit and delete products with photos, stock and price; search and paginated lists.
- **Offline-first**: every read and write goes to local SQLite first. Offline changes are stored as queued actions and replayed in order when connectivity returns.
- **Cloud sync**: two-way sync between SQLite and Cloud Firestore, with product images in Firebase Storage.
- **Receipt printing**: USB, Bluetooth, BLE and network ESC/POS printers; 58 mm, 72 mm and 80 mm paper.
- **Sign-in**: Firebase Authentication with Google Sign-In; profile management.
- **White-label ready**: app name, receipt header and footer line set at build time (see [Configuration](docs/configuration.md)).
- **UI**: Material Design 3, light and dark themes, reusable widget kit.
- **Codebase**: Clean Architecture, Riverpod notifiers, GoRouter, dependency injection, unit tests for data and domain layers.

## Quickstart

Requirements: Flutter (Dart SDK ^3.8.1) and a Firebase project.

```sh
git clone https://github.com/spiderth0n/flupos.git
cd flupos
flutter pub get

# 1. Generate Firebase config for YOUR Firebase project
dart pub global activate flutterfire_cli
flutterfire configure

# 2. Create config.json from the example and set your Google web client ID
cp config.example.json config.json

# 3. Run
flutter run --dart-define-from-file config.json
```

Then enable Google sign-in, Firestore and Storage in Firebase and apply the rules and indexes in [docs/configuration.md](docs/configuration.md).
Without `lib/firebase_options.dart` the app does not compile; the template is [`lib/firebase_options.example.dart`](lib/firebase_options.example.dart).

## Documentation

| Guide | What it covers |
| ----- | -------------- |
| [Getting started](docs/getting-started.md) | Install, Firebase setup, first run on each platform |
| [Configuration](docs/configuration.md) | `config.json`, branding, locale and currency, Firebase rules and indexes |
| [Architecture](docs/architecture.md) | Layers, offline sync, queued actions, printing |
| [Deployment](docs/deployment.md) | Release builds, signing, white-label checklist |
| [Changelog](CHANGELOG.md) | What changed in each version |
| [Contributing](CONTRIBUTING.md) | How to propose changes |
| [Security](SECURITY.md) | Reporting issues and deployment hardening |

Agent guides kept at the repo root: [CLAUDE.md](CLAUDE.md) (conventions), [UI.md](UI.md), [DATABASE.md](DATABASE.md), [WORKFLOW.md](WORKFLOW.md).

## Architecture

<img src="docs/architecture.png" alt="Architecture">

```
lib/
├── app/            # App root, dependency injection, routing
├── core/           # Services (database, connectivity, printer), themes, utilities, constants
├── data/           # Datasources (local SQLite, remote Firestore), models, repository implementations
├── domain/         # Entities, repository interfaces, usecases
└── presentation/   # Riverpod providers, screens, reusable widgets
```

## Tests

```sh
flutter analyze --no-fatal-infos
flutter test
```

The local database tests need the system SQLite library (`libsqlite3`), and some `PingService` tests run the system `ping` command against 8.8.8.8, so they need `ping` plus outbound ICMP.

## Editions and licensing

The source is MIT licensed (see [LICENSE](LICENSE)), which allows commercial use, modification and resale as long as the copyright notice is kept.
Commercial editions below are **placeholders**; prices and terms are not set.

| Edition (placeholder) | Includes | Price |
| --------------------- | -------- | ----- |
| Community | Source under MIT | Free |
| Commercial (placeholder) | White-label setup help, deployment support | TBD |
| Agency (placeholder) | Multi-client use, priority support | TBD |

## Credits

flupos is based on the open-source Flutter POS project by Elriz Wiraswara, used under the MIT License. The original copyright notice is kept in [LICENSE](LICENSE).

## What's next?

- New here? Start with [Getting started](docs/getting-started.md).
- Rebranding for a client? See [Configuration](docs/configuration.md#branding) and the [Deployment](docs/deployment.md) checklist.
- Changing code? Read [CLAUDE.md](CLAUDE.md) and [CONTRIBUTING.md](CONTRIBUTING.md).
