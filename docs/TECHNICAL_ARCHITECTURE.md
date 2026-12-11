# PhotoMind AI — Technical Architecture

## 1. Architecture overview

Android-first Flutter application with native Android services for media access, permission handling, and system-mediated deletion.

### Proposed technology stack

| Area | Technology |
|---|---|
| UI | Flutter / Dart |
| Android integration | Kotlin platform channels or Pigeon |
| Authentication | Firebase Authentication with Google sign-in |
| Media inventory | Android MediaStore |
| Local database | SQLite with Drift |
| On-device image inference | LiteRT (TensorFlow Lite runtime) |
| OCR | Google ML Kit Text Recognition |
| Background work | Android WorkManager |
| Local preferences | SharedPreferences or a typed local settings store |

No application backend is required for the first MVP beyond Firebase Authentication and optional remote configuration. Media analysis must not depend on network connectivity.

## 2. High-level modules

- app: startup, navigation, dependency setup
- auth: Google sign-in and session handling
- privacy: consent explanation and permission state
- media: MediaStore query, URI access, incremental inventory
- scanner: scan orchestration and resumable work
- ai: classifier, OCR, blur estimation, duplicate detection
- categorization: rules, confidence, user corrections
- storage: Drift database and repositories
- cleanup: selection review and Android deletion/trash requests
- history: scan and cleanup records
- settings: user preferences and privacy controls
- platform/android: Kotlin implementations and platform API adapters

## 3. Android media permissions

Permission behavior must be version-aware:

- Android 12L and below: READ_EXTERNAL_STORAGE, subject to OS version and target SDK behavior.
- Android 13: READ_MEDIA_IMAGES and READ_MEDIA_VIDEO for the media types the app actually needs.
- Android 14 and later: support selected/partial photo and video access using READ_MEDIA_VISUAL_USER_SELECTED where applicable, and reconcile the accessible set when access changes.

Use MediaStore rather than requesting broad file-management access. Re-check permissions on app resume because the user can change access in system settings.

## 4. Media inventory

Use MediaStore content URIs as stable references where possible. Store metadata such as media ID, URI, MIME type, dimensions, size, timestamps, duration, and available relative path. Do not copy original media into the app database.

Implement paging and incremental queries. Reconcile removed or newly inaccessible items. Treat folder/source inference as a hint, not guaranteed truth.

## 5. Local AI pipeline

1. Metadata extraction.
2. Source/path hint analysis.
3. On-device image classification using LiteRT.
4. Selective OCR using ML Kit.
5. Duplicate detection:
   - SHA-256 for exact byte-identical files when safely available.
   - Perceptual hash for visually similar images.
6. Blur / quality estimation, for example a Laplacian-variance heuristic.
7. Confidence scoring and persistence.

AI models must be bundled or otherwise obtained without sending user media to a server. Model licensing, size, device compatibility, and benchmark accuracy must be validated before release.

## 6. Local data model

Suggested tables:

- users: local user/profile reference and auth metadata only; do not store credentials.
- media_items: MediaStore ID, content URI, MIME type, dimensions, size, timestamps, source hint, scan status.
- categories: category definitions.
- media_category_mapping: media item, category, confidence, source of classification, user override.
- scan_history: start/end time, counts, outcome, error summary.
- cleanup_history: selected item references, requested action, result, timestamp.
- app_settings: user preferences and scan configuration.

Store only the minimum data required. Avoid persisting OCR text unless a specific user-facing feature requires it; if persisted, keep it local and provide a clear retention policy.

## 7. Deletion workflow

The app must not directly or silently remove media. Present a review screen, then request Android system confirmation through the appropriate MediaStore request API. Handle user cancellation and OS/API-level differences. Refresh the media inventory after the request completes.

## 8. Offline behavior

After successful Google authentication, scanning, categorization, OCR, duplicate analysis, and review should function offline. Authentication renewal and optional configuration may require connectivity. Do not block local media management on remote AI services.

## 9. Security and reliability

- Keep Firebase configuration limited to authentication use.
- Never log media content, OCR text, private labels, or full sensitive paths.
- Use secure platform storage for tokens through supported Firebase SDK behavior.
- Validate content URI access before processing.
- Use bounded queues, cancellation, and resumable background work.
- Respect battery and thermal constraints; process in batches.
- Provide clear states for permission-limited, inaccessible, and unsupported media.

## 10. Performance and device validation

Benchmark on low-, mid-, and high-range Android devices. Measure scan throughput, memory use, battery impact, classifier latency, OCR latency, and database query performance. Establish numerical targets only after representative-device profiling.
