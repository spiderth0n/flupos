# Configuration

## config.json

Passed with `--dart-define-from-file config.json`. Keys:

| Key | Required | Purpose |
| --- | -------- | ------- |
| `GOOGLE_SERVER_CLIENT_ID` | Yes, for Google sign-in | Web client ID from the Firebase Google sign-in provider |
| `APP_NAME` | No | Name shown in the app (default `flupos`) |
| `RECEIPT_HEADER` | No | Receipt header (default: app name) |
| `RECEIPT_SUBHEADER` | No | Line under the receipt header, e.g. address or phone (default: hidden) |

Each key can also be passed directly, e.g. `--dart-define=APP_NAME="My Shop"`.

## Branding

Set `APP_NAME`, `RECEIPT_HEADER` and `RECEIPT_SUBHEADER` in `config.json`. These change the in-app title, welcome and sign-in text, About screen and printed receipts.
The launcher name and icon on each platform are set in platform files:

| Platform | Launcher name | Icon |
| -------- | ------------- | ---- |
| Android | `android/app/src/main/AndroidManifest.xml` (`android:label`) | `android/app/src/main/res/mipmap-*/ic_launcher.png` |
| iOS | `ios/Runner/Info.plist` (`CFBundleDisplayName`) | `ios/Runner/Assets.xcassets/AppIcon.appiconset/` |
| macOS | `macos/Runner/Configs/AppInfo.xcconfig` (`PRODUCT_NAME`) | `macos/Runner/Assets.xcassets/AppIcon.appiconset/` |
| Windows | `windows/runner/Runner.rc` | `windows/runner/resources/app_icon.ico` |
| Linux | `linux/my_application.cc` | n/a |
| Web | `web/manifest.json`, `web/index.html` | `web/icons/` |

The Dart package name (`flutter_pos`) and bundle identifiers (`com.elriztechnology.flutter_pos`) are internal and can stay unchanged.

## Locale and currency

Defaults are in `lib/core/locale/app_locale.dart`: locale `id_ID`, currency Rupiah, phone code `+62`. Change `defaultLocale` and `defaultPhoneCode` there to switch language and currency formatting.

## Firebase rules

Cloud Firestore (sample; tighten before production, see [SECURITY.md](../SECURITY.md)):

```
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

Firebase Storage:

```
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## Firestore indexes

Queries need the composite indexes shown here:

<img src="firestore_indexes.png" alt="Cloud Firestore Indexes" width="800">
