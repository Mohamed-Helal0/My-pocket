# My Pocket

This repository contains the skeleton of a **Flutter** mobile application called *My Pocket*, an expense tracking app with categories, goals, payment methods, ads, and in-app subscriptions. The app supports both **Arabic** and **English** and is designed to be publishable to Google Play.

## Features planned

- User authentication via email (Firebase Auth)
- Expense categories and per-category tracking
- Goals with linked expenses
- Payment methods (cash, card, etc.)
- Cloud sync using Firebase Firestore
- Offline support and local caching
- In-app purchases and subscription plans for premium features
- Ads integration (e.g. AdMob) for free tier
- Voice input for logging expenses (speech-to-text)
- Arabic/English localization (RTL support)

## Project structure

- `lib/` – main Dart code (screens, models, services, widgets)
- `pubspec.yaml` – dependencies and assets

## Getting started

1. Install [Flutter](https://flutter.dev/docs/get-started/install) on your development machine.
2. Clone this repository and open it in VS Code or Android Studio.
3. Run `flutter pub get` to fetch dependencies.
4. Configure Firebase for Android/iOS:
   - Create a Firebase project and add Android/iOS apps.
   - Download `google-services.json`/`GoogleService-Info.plist` and place them in `android/app/` and `ios/Runner/` respectively.
5. Add AdMob app IDs and configure `AndroidManifest.xml`/`Info.plist`.
6. Implement UI and features incrementally (login, home, add expense, etc.).
7. To build and test:
   ```bash
   flutter run
   ```

## Ads and Subscriptions

- Use `google_mobile_ads` package for AdMob banners/interstitials.
- Use `in_app_purchase` for handling purchases and subscriptions.
- Premium plan can unlock features such as reports export, unlimited categories, themes, etc.
- Free tier shows ads and restricts certain features.

## Localization

- Use `.arb` files under `lib/l10n/` for strings.
- Switch locale using `Locale('en')` or `Locale('ar')`.

## Voice Input

- `speech_to_text` package listens to the user and converts spoken phrases to text which can then be parsed to create an `Expense`.

## Next Steps

- Complete auth and Firestore integration.
- Build screens for expenses, categories, goals, and settings.
- Add voice-to-expense parsing logic.
- Configure Google Play Console with app details and subscription products.
- Test on multiple devices and languages.

Feel free to extend the app with more features and UI polish.
