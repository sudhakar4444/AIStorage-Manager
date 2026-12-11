# Android and Firebase Setup

The repository contains the first Flutter/Dart source files and a native Android MediaStore bridge. The generated Flutter platform wrapper and Firebase project configuration must be completed locally before a device build.

## 1. Prerequisites

- Flutter stable SDK
- Android Studio and Android SDK
- JDK version supported by the installed Flutter/Android Gradle template
- A Firebase project with Android app ID `com.fidexon.photomindai`

## 2. Generate the Flutter platform wrapper

Clone the repository and switch to the development branch:

```bash
git clone https://github.com/sudhakar4444/AIStorage-Manager.git
cd AIStorage-Manager
git checkout development
```

Generate the missing Flutter platform files in the repository root (review generated files before committing):

```bash
flutter create --platforms=android --org com.fidexon --project-name photomind_ai .
```

Keep the existing `lib/`, `pubspec.yaml`, `analysis_options.yaml`, and product documentation. Confirm the generated Android namespace and application ID are `com.fidexon.photomindai`. If the generated Kotlin MainActivity is at a different package path, retain the package declaration and location documented in this repository.

## 3. Configure Firebase Google Authentication

1. Create or select a Firebase project.
2. Register an Android app with package name `com.fidexon.photomindai`.
3. Add SHA-1 and SHA-256 fingerprints for debug and release signing certificates.
4. Enable Google as a sign-in provider in Firebase Authentication.
5. Download `google-services.json` into `android/app/`. Do not commit this file.
6. Configure the Google Services Gradle plugin following the current FlutterFire/Firebase Android setup instructions.
7. Run FlutterFire CLI to generate `lib/firebase_options.dart` if using explicit FlutterFire options, then initialize Firebase with `DefaultFirebaseOptions.currentPlatform` in `main.dart`.

Do not publish signing keys, service-account credentials, or private configuration.

## 4. Install dependencies

```bash
flutter pub get
```

## 5. Run static checks and app

```bash
flutter analyze
flutter test
flutter run
```

## 6. Current implementation boundary

- Google sign-in screen and Firebase Auth service are scaffolded; sign-in requires Firebase configuration.
- Dashboard and Android MediaStore image-count channel are scaffolded.
- Runtime media permission behavior must be tested and refined across Android 12L, 13, and 14+ including selected-photo access.
- The on-device classifier, OCR, duplicate analysis, Drift database implementation, scan scheduling, and system-confirmed deletion flow are not implemented yet.
- Do not treat the initial media count bridge as a complete scanner.
