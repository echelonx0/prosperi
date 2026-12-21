# Prosperi Flutter

Illustrative savings comparison. No live tax rates, investment recommendations,
accounts, custody, wallet, or production API calls.

Use the Flutter version in `.flutter-version`. From the repository root:

```sh
flutter pub get --enforce-lockfile
flutter analyze
flutter test
flutter run -d chrome
```

`assets/advisory-comparison-v1.json` is the example response shared with
the web client. Copy the agreed fixture unchanged when the contract changes.
Both clients should reject unsupported versions rather than silently
reinterpret the response. All amounts are in cents (ZAR); no calculations are
performed here beyond displaying the contribution.
