# Architecture

<img src="architecture.png" alt="Architecture">

## Layers

- **presentation**: screens and Riverpod notifiers. Screens never call repositories directly.
- **domain**: entities, repository interfaces and usecases. No Flutter or Firebase imports.
- **data**: repository implementations and datasources. Local datasources use SQLite (sqflite; FFI on Windows and Linux), remote datasources use Firestore, Firebase Auth and Storage.
- **core**: database, connectivity (ping), printer, logging and device info services, themes and utilities.
- **app**: startup, dependency injection and GoRouter routes.

Errors are returned as `Result<T>` (success or failure) rather than thrown across layers.

## Offline-first sync

1. Reads come from SQLite.
2. Writes go to SQLite first. If the device is offline, the change is recorded in the `QueuedAction` table with the repository, method and parameters.
3. A ping-based connectivity service detects when the internet returns.
4. Queued actions are replayed in order against Firestore, then removed from the queue.
5. Products, transactions and the user profile are synced between SQLite and Firestore.

The home screen sync button shows **Synced** when no actions are queued and **Pending** otherwise.

## Printing

`lib/core/services/printer/printer_service.dart` scans for and connects to USB, Bluetooth, BLE and network ESC/POS printers and prints receipts. The receipt header comes from `Branding` (see [configuration.md](configuration.md#branding)).

## Database

See [DATABASE.md](../DATABASE.md) for tables and columns.
