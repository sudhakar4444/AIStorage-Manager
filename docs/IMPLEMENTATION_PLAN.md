# PhotoMind AI — MVP Implementation Plan

## 1. Delivery approach

Build in small, reviewable increments on the development branch. Keep main stable. Each milestone should include code review, device testing, and a documented acceptance result.

## 2. Workstreams

### A. Project foundation
- Create Flutter application structure and Android package ID: com.fidexon.photomindai.
- Configure environments, linting, formatting, and dependency management.
- Add navigation, theme, error handling, and logging rules.
- Establish CI checks for formatting, analysis, and tests.

### B. Authentication and privacy
- Configure Firebase project and Google sign-in.
- Implement login, logout, session restoration, and auth error states.
- Add privacy explanation and permission education.
- Verify no media content is transmitted.

### C. Android media access
- Implement version-aware media permissions.
- Query MediaStore with pagination.
- Handle partial access, permission revocation, inaccessible URIs, and media changes.
- Persist local inventory through Drift.

### D. Scanning and AI
- Implement resumable scan orchestration.
- Integrate a validated LiteRT image model.
- Integrate ML Kit OCR for selected candidate images.
- Add exact and perceptual duplicate detection.
- Add blur/quality estimation.
- Persist confidence and user corrections.

### E. Review and cleanup
- Build dashboard, category list, and media review grid.
- Add filters, sorting, and selection review.
- Add system-confirmed trash/delete flow.
- Refresh inventory and record cleanup outcomes.

### F. Quality and release
- Test permissions across Android versions.
- Test offline behavior after login.
- Profile large libraries and low-memory devices.
- Verify privacy claims with network inspection.
- Prepare Play Store privacy disclosures and release checklist.

## 3. Indicative schedule

The earlier planning estimate was approximately 46 working days. Treat this as an initial planning baseline, not a delivery commitment; revise after model selection, device profiling, and technical spikes.

| Phase | Focus | Indicative duration |
|---|---|---:|
| 1 | Foundation, navigation, authentication | 6 days |
| 2 | Permissions, MediaStore, local database | 8 days |
| 3 | Scan engine and AI integrations | 12 days |
| 4 | Dashboard, categories, review experience | 8 days |
| 5 | Cleanup workflow, history, settings | 5 days |
| 6 | QA, performance, privacy validation | 7 days |
| **Total** | | **46 working days** |

## 4. QA matrix

Validate at minimum:
- Android 12L or earlier supported device
- Android 13 device
- Android 14+ device with full and selected photo access
- Low-memory device
- Large media library
- Device with no media
- Offline mode after authentication
- Revoked and restored permissions
- Duplicate files with different filenames
- Similar but non-identical images
- OCR on clear and poor-quality documents
- User cancellation of system deletion confirmation

## 5. Acceptance criteria

- Google sign-in and session restoration work.
- Permission prompts explain the need and support partial access.
- Media scan and analysis run locally.
- Scan can resume and reconcile changed media.
- Categories display confidence-aware results and allow user correction.
- Duplicate and blurry suggestions are review-only.
- Sensitive items are hidden by default.
- No automatic deletion occurs.
- Android system confirmation is required for deletion/trash.
- Network inspection confirms no media, thumbnails, OCR text, or sensitive labels are uploaded.

## 6. Key risks and decisions still requiring validation

- LiteRT model choice, license, binary size, and accuracy.
- OCR battery/performance impact on large libraries.
- Android version and target SDK permission behavior.
- MediaStore URI access behavior across OEM devices.
- Perceptual hash thresholds and false-positive handling.
- Definition of "blurry" and user-facing confidence language.
- Whether cleanup means trash or permanent deletion in each supported Android version.

## 7. Delivery rule

Do not market the app as perfectly identifying bills, sensitive images, duplicates, or blurry media. All automated results are suggestions; users remain in control.
