# Brew & Bean: final project

## Setup (once)
1. `flutter pub add firebase_core firebase_auth provider http google_sign_in`
2. Create a project in the Firebase console. Authentication > Sign-in method: enable Email/Password and Google.
3. `dart pub global activate flutterfire_cli`, then `flutterfire configure` (creates `lib/firebase_options.dart`).
4. For Google sign-in on Android: run `cd android && ./gradlew signingReport`, add the SHA-1 to the Android app in Firebase project settings, then run `flutterfire configure` again.
5. `flutter run`
