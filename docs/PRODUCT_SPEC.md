# PhotoMind AI — Product Specification

**Product:** PhotoMind AI  
**Platform:** Android first  
**Positioning:** AI-powered digital storage management  
**Tagline:** Organize Smarter. Keep What Matters.

## 1. Product objective

Help users understand, organize, and safely manage photos and videos on their Android device. AI analysis must run on-device. User media and derived sensitive content must not be uploaded.

## 2. Confirmed product decisions

- Android-first release.
- Google login required.
- On-device AI; no photo uploads.
- After initial authentication, media scanning and organization should work offline.
- User approval is required before any media is deleted.
- Initial implementation: Flutter UI with native Android integration.

## 3. MVP user journey

1. Launch and introduction.
2. Sign in with Google.
3. Explain privacy and request media permissions.
4. Show dashboard and storage overview.
5. Scan device media incrementally.
6. Classify and group media locally.
7. Let users inspect category results.
8. Let users select items and invoke Android's system deletion/trash confirmation.
9. Show scan and cleanup history.
10. Provide privacy, permission, and app settings.

## 4. MVP screens

- Splash / app initialization
- Welcome and privacy explanation
- Google sign-in
- Permission education and permission state
- Dashboard: media count, storage overview, category summaries, scan status
- Scan progress and scan result
- Category list
- Category detail / media review grid
- Duplicate review
- Blurry and low-quality review
- Screenshots
- Documents and bills
- Sensitive items (hidden by default; explicit user access)
- Cleanup review and confirmation handoff
- Cleanup history
- Settings: privacy, permissions, scan preferences, account, about

## 5. Initial categories

Camera Photos, WhatsApp, Screenshots, Bills & Invoices, Documents, Graphics & Designs, Sensitive, Duplicates, Blurry & Low Quality, Downloads, and Other.

Category and source detection are estimates. The UI must communicate uncertainty and allow correction. WhatsApp content can only be shown when it is indexed and accessible through Android media APIs.

## 6. Privacy requirements

- Never upload original photos or videos.
- Never upload thumbnails, OCR text, or sensitive labels.
- Keep media references and analysis results in local app storage.
- Do not transmit image content to analytics or crash reporting.
- Explain why each Android permission is needed.
- Handle partial media access and permission revocation.
- Sensitive media is hidden by default.
- Do not delete automatically or in the background.

## 7. AI and media analysis

Pipeline:
1. Read MediaStore metadata and content URI.
2. Detect likely source using available metadata/path hints.
3. Run on-device image classification.
4. Run OCR selectively for likely document or bill candidates.
5. Detect exact and visually similar duplicates.
6. Estimate blur / low quality.
7. Save category, confidence, and analysis status locally.
8. Present results for user review.

Use confidence thresholds and review states. Never present classification, OCR, duplicate, or sensitive-content detection as perfect.

## 8. Deletion safety

Deletion must be initiated only after the user selects items and reviews the selection. Use Android system-mediated confirmation APIs such as MediaStore createTrashRequest() or createDeleteRequest() where supported. Handle cancellation, denial, and partial completion. Keep an audit record without copying media content.

## 9. Out of scope for initial MVP

- Cloud photo backup or synchronization
- Uploading photos for AI analysis
- Automatic deletion
- iOS release
- Social sharing or public galleries
- Paid subscription and advanced billing
- Remote AI inference

## 10. Product success criteria

- Users can authenticate with Google.
- App explains and correctly handles media permissions, including partial access.
- Media inventory and analysis work locally.
- Users can inspect and correct categorization.
- Duplicate and quality suggestions are reviewable.
- Deletion always requires system/user confirmation.
- No photo, thumbnail, OCR text, or sensitive label is uploaded.
