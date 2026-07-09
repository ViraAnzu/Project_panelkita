# PanelKita App

PanelKita is a Flutter mobile application prototype for an Indonesian market research panel. The app lets panelists submit shopping receipts, earn points, and manage their profile.

## Project Structure

- `lib/main.dart` — App entry point and Provider setup
- `lib/screens/` — UI screens and navigation flows
  - `login_screen.dart` — Login screen with SharedPreferences login state
  - `home_screen.dart` — Main dashboard with bottom navigation
  - `input_step1_screen.dart` — Step 1: store and purchase date input
  - `input_step2_screen.dart` — Step 2: receipt photo and total amount input
  - `input_step3_screen.dart` — Step 3: product details and final submission
  - `posts_screen.dart` — List of posts fetched from API using Provider
  - `forgot_password_screen.dart` — Password recovery screen
  - `history_screen.dart` — Shopping history screen
  - `profile_screen.dart` — User profile screen with notification demo
- `lib/controllers/` — Controller layer for app logic
- `lib/models/` — Data models such as `Post`
- `lib/providers/` — Provider state management classes
- `lib/services/` — API and notification services
- `lib/theme/app_colors.dart` — App color definitions
- `lib/widgets/custom_text_field.dart` — Reusable text field widget

## Screenshots

![PanelKita login screen](assets/screenshots/login_screen.png)

![PanelKita home screen](assets/screenshots/home_screen.png)

![PanelKita posts screen](assets/screenshots/posts_screen.png)

![PanelKita profile screen](assets/screenshots/profile_screen.png)

![PanelKita app overview](assets/screenshots/app_overview.png)

## Features

- Login screen with forgot password navigation
- Bottom navigation with Beranda, Riwayat, and Profil tabs
- Three-step purchase submission flow
- Input validation for required fields and numeric values
- Editable product detail entry
- Success confirmation dialog after submission
- Mock history and profile views
- MVC-style architecture with Provider state management
- API integration using public JSONPlaceholder posts data
- Local storage using SharedPreferences for login status and auth token
- Local notification demo from Profile screen

## Requirements

- Flutter SDK
- Dart SDK
- Android Studio / VS Code (recommended)
- Android emulator or device for running the app

## Run the app

From the project root:

```bash
flutter pub get
flutter run
```

To run on a specific device or emulator:

```bash
flutter devices
flutter run -d <device_id>
```

## Notes

- This project is an app prototype and currently uses mock data for history and profile screens.
- Camera/photo upload and biometric login are placeholders and not fully implemented.

## Author

Created as a learning project for Mobile Computing coursework.
