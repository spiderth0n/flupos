# Deployment

## Release builds

```sh
flutter build apk --release --dart-define-from-file config.json
flutter build appbundle --release --dart-define-from-file config.json
flutter build ios --release --dart-define-from-file config.json
flutter build windows --release --dart-define-from-file config.json
flutter build macos --release --dart-define-from-file config.json
flutter build linux --release --dart-define-from-file config.json
flutter build web --release --dart-define-from-file config.json
```

## Before distributing

- [ ] `lib/firebase_options.dart` generated for your own Firebase project
- [ ] Android `google-services.json` and iOS/macOS `GoogleService-Info.plist` from your own project
- [ ] Firestore and Storage rules restricted to each shop's own data
- [ ] Android release signing configured with your own keystore (`android/app/build.gradle.kts` currently signs release with debug keys)
- [ ] Branding set: `APP_NAME`, `RECEIPT_HEADER`, `RECEIPT_SUBHEADER`, launcher names and icons
- [ ] Locale and currency set in `lib/core/locale/app_locale.dart`
- [ ] Version bumped in `pubspec.yaml`
- [ ] `flutter analyze --no-fatal-infos` and `flutter test` pass
- [ ] MIT license notice included in distributions

## What's next?

- Branding details: [configuration.md](configuration.md#branding)
- Security notes: [SECURITY.md](../SECURITY.md)
