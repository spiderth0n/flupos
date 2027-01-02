# Security

## Reporting a vulnerability

Please do not open a public issue for security problems. Report them privately to the repository owner, spiderth0n, through GitHub, with steps to reproduce and the affected platform.

## Deployment hardening

- **Firestore and Storage rules**: the sample rules allow any signed-in user to read and write all data. Before real use, restrict each document to its owner or shop (for example by checking `createdById == request.auth.uid`).
- **Firebase project**: deploy against a Firebase project you own. Replace the iOS and macOS `GoogleService-Info.plist` files that ship with the upstream author's project.
- **Android signing**: release builds are signed with debug keys by default. Configure your own keystore before distributing.
- **Config files**: `config.json` and generated Firebase files are gitignored. Keep it that way for private values.
