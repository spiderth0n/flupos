/// White-label branding for the app.
///
/// Every value can be overridden at build time with `--dart-define` or a
/// `config.json` passed via `--dart-define-from-file` (see config.example.json).
class Branding {
  // Prevents instantiation and extension
  Branding._();

  /// Name shown in the app title, welcome and sign-in screens, and About screen.
  static const String appName = String.fromEnvironment(
    'APP_NAME',
    defaultValue: 'flupos',
  );

  /// Header printed at the top of receipts.
  static const String receiptHeader = String.fromEnvironment(
    'RECEIPT_HEADER',
    defaultValue: appName,
  );

  /// Optional line printed under the receipt header (store address, phone, website). Empty hides it.
  static const String receiptSubheader = String.fromEnvironment(
    'RECEIPT_SUBHEADER',
  );

  /// Optional support or project URL shown on the About screen. Empty hides the link.
  static const String supportUrl = String.fromEnvironment('SUPPORT_URL');
}
