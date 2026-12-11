# PhotoMind AI

**Organize Smarter. Keep What Matters.**

PhotoMind AI is an Android-first, privacy-focused digital storage management app. It helps users review and organize photos and videos with on-device AI.

## Product principles

- Google sign-in is required.
- Photo and video analysis runs on the device.
- No photo uploads, thumbnail uploads, OCR-text uploads, or sensitive-label uploads.
- Scanning and organization work offline after initial authentication.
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

## Android application ID

`com.fidexon.photomindai`

## Development status

This repository currently contains the product and engineering foundation. The Android application implementation has not yet been scaffolded. Development work is being prepared on the `development` branch; `main` is kept separate.

## Privacy note

The privacy requirements above are product requirements. They must be verified through implementation review and network testing before the app is released or makes production privacy claims.
