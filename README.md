# Daily Updates — Flutter starter

Premium bilingual news-reader UI starter for Android and iOS.

## Included
- Premium navy/white Material 3 theme
- Onboarding with language, region and interest selection UI
- Home, categories, trending, saved, profile, article, search, settings and notifications screens
- Bottom navigation with go_router
- Demo article data and image placeholders
- Firebase dependencies included for the next integration stage

## Requirements
- Flutter stable (Dart 3.3+)
- Android Studio or Xcode for device builds
- Firebase project for authentication, Firestore and messaging (not configured in this UI-only starter)

## Run
```bash
flutter pub get
flutter run
```

## Firebase setup (next integration step)
1. Create a Firebase project in the Firebase Console.
2. Install FlutterFire CLI: `dart pub global activate flutterfire_cli`
3. Run `flutterfire configure` from this project directory.
4. Add Firebase initialization in `main.dart` using generated `firebase_options.dart`:
   ```dart
   await Firebase.initializeApp(
     options: DefaultFirebaseOptions.currentPlatform,
   );
   ```
5. Enable Google provider in Firebase Authentication.
6. Configure Android SHA-1/SHA-256 fingerprints and iOS URL scheme as required by Firebase.
7. Add Firestore security rules before storing user data.
8. Configure Firebase Cloud Messaging and platform notification permissions.

## Important scope notes
This deliverable is the UI + navigation starter. Firebase packages are included, but Firebase initialization, Google sign-in, Firestore persistence, push notifications, real news APIs, and true Urdu localization are not yet wired. The onboarding and settings currently demonstrate UI state only. Bookmarks and articles use demo data.

## Suggested next implementation
- Add Firebase initialization and AuthRepository
- Implement anonymous/guest mode and Google sign-in
- Add Firestore article/bookmark repositories
- Add ARB localization and RTL support
- Connect a licensed news API through a secure backend
- Replace demo image URLs and article data with real provider content
