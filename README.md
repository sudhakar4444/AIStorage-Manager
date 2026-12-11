# PhotoMind AI

**Organize Smarter. Keep What Matters.**

PhotoMind AI is an Android-first, privacy-focused digital storage management app. It is designed to help users review and organize photos and videos with on-device AI.

## Product principles

- Google sign-in is required.
- Photo and video analysis runs on the device.
- No photo, thumbnail, OCR text, or sensitive-label uploads.
- Scanning and organization should work offline after initial authentication.
- AI findings are suggestions; users review and decide.
- No media is deleted automatically. Android system confirmation is required.

## Planned technology

- Flutter / Dart UI
- Kotlin Android integration
- Firebase Authentication (Google)
- Android MediaStore
- SQLite with Drift
- LiteRT for on-device image classification
- Google ML Kit for OCR
- WorkManager for background processing

## Repository documentation

- [Product specification](docs/PRODUCT_SPEC.md)
- [Technical architecture](docs/TECHNICAL_ARCHITECTURE.md)
- [Implementation and QA plan](docs/IMPLEMENTATION_PLAN.md)
- [Android and Firebase setup](docs/ANDROID_SETUP.md)

## Android application ID

`com.fidexon.photomindai`

## Development status

The `development` branch contains the initial Flutter source scaffold, Google sign-in flow, dashboard starter screen, Android MediaStore image-count bridge, and project documentation.

The generated Flutter platform wrapper and Firebase project configuration still need to be completed locally. On-device classification, OCR, duplicate analysis, the Drift database, resumable scanning, and system-confirmed cleanup are planned next milestones and are not yet implemented.

## Privacy note

Privacy statements are product requirements and must be verified through implementation review and network testing before release. The current scaffold is not a production-ready privacy-validated release.
