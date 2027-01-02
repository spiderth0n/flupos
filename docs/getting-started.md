# Getting started

## Prerequisites

- Flutter with Dart SDK ^3.8.1 (`flutter --version`)
- A Firebase account
- Platform toolchains for your target (Android Studio, Xcode, Visual Studio, or Linux build tools)

## Steps

1. Clone and install dependencies:
   ```sh
   git clone https://github.com/spiderth0n/flupos.git
   cd flupos
   flutter pub get
   ```
2. Create a Firebase project and register the apps for the platforms you target.
3. Generate `lib/firebase_options.dart`:
   ```sh
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   Or copy `lib/firebase_options.example.dart` to `lib/firebase_options.dart` and fill in your values.
4. Android: make sure `android/app/google-services.json` exists (written by `flutterfire configure`, or copy `android/app/google-services.example.json` and fill it in).
5. iOS and macOS: replace `ios/Runner/GoogleService-Info.plist` and `macos/Runner/GoogleService-Info.plist` with files from your own Firebase project.
6. In Firebase console enable Authentication with the Google provider, Cloud Firestore and Storage. Apply rules and indexes from [configuration.md](configuration.md).
7. Copy `config.example.json` to `config.json` and set `GOOGLE_SERVER_CLIENT_ID` to the Web client ID from the Google sign-in provider.
8. Run:
   ```sh
   flutter run --dart-define-from-file config.json
   ```
   Pick a device with `flutter devices` and `-d <device>`.

## What's next?

- Brand the app: [configuration.md](configuration.md#branding)
- Build a release: [deployment.md](deployment.md)
- Understand sync: [architecture.md](architecture.md)
