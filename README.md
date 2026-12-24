# Fa Store – Bilingual Shopping App

A shopping app built with Flutter and Firebase, available in English and Arabic.

**Live demo:** https://course-app-505d8.web.app

> This is a Flutter course project that uses the Fa brand with permission. It is not the official Fa store, and the products are demo data from [DummyJSON](https://dummyjson.com).

## Features

- **Accounts:** sign up, log in, log out and reset your password with Firebase Authentication
- **Google sign-in:** available on the web version
- **Products:** a product grid and a details page, loaded from a REST API
- **Two languages:** switch between English and Arabic in the settings
- **Light and dark themes:** follows the device theme at first, and can be changed in the settings
- **Clear feedback:** loading, empty and error screens with a retry button, plus pull to refresh
- **Animated splash screen and onboarding** for new visitors

## Built with

| Tool | Used for |
| --- | --- |
| Flutter and Dart | The app and its interface |
| Firebase Authentication | Email and Google accounts |
| Firebase Hosting | Hosting the web version |
| Provider | State management |
| http | Requests to the product API |
| easy_localization | English and Arabic text |
| introduction_screen, flutter_animate | Onboarding and splash animations |

## How it is organized

```
lib/
├── main.dart     App setup, providers and routes
├── models/       Product data model
├── pages/        Splash, onboarding, login, sign-up, home, details, settings
├── providers/    Theme, language, user and product state
├── services/     Firebase Authentication and product API calls
├── theme/        Colors and light/dark themes
└── widgets/      Reusable buttons, text fields, cards and status views
```

- **`AuthGate`** listens to the user state and shows either the home page or the login page.
- **Services** talk to Firebase and the API, **providers** hold the state, and **pages** only display it.
- **Error codes** are turned into messages the user can understand, in both languages.

## Run it yourself

You need a Flutter version that includes Dart 3.13.5 or later.

```bash
git clone https://github.com/tasneemaldernawi-oss/login-page.git
cd login-page
flutter pub get
flutter run -d chrome
```

The project is connected to my Firebase project. To use your own, run `flutterfire configure`.

## Known limits

- Google sign-in works on the web version only.
- There is no cart or checkout yet.
- The selected theme resets when the app restarts.

## Author

**Tasneem Aldernawi**
[GitHub](https://github.com/tasneemaldernawi-oss) · [LinkedIn](https://www.linkedin.com/in/tasneem-aldernawi/)
