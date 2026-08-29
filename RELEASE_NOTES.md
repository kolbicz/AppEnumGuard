# AppEnumGuard 1.2

Rootless compatibility and corrected vulnerable-version range.

## Changes

* Added a conventional rootless build with arm64 and arm64e slices.
* Supports any rootHide jailbreak environment through an explicit arm64e
  rootHide package; no jailbreak-specific integration is required.
* Changed the package firmware range to iOS 15.0 through 18.4.1. Apple fixed
  CVE-2025-31207 in iOS 18.5, so the package cannot be installed there or on a
  later release.
* Added a polished application icon to the sandboxed tester and included all
  required iPhone and iPad icon sizes in its IPA.
* Redesigned the tester with direct icon buttons for WhatsApp, YouTube, and
  Spotify. It reports green when the selected app is not detectable and red
  when it is detectable, without a separate confirmation control.
* Added portrait and landscape rotation with a scrollable adaptive layout.
* Normalized Spotify, Dopamine, and Reddit selector artwork to the same flat
  visual style as the other choices.
* Added Dopamine, TrollStore, and Reddit to the tester's icon grid.
* Red results now state that AppEnumGuard is not installed. Added an in-app
  project description and clickable GitHub link.
* Simplified result handling: only the known vulnerable `9 / 7` signature is
  red; all other numeric results are green instead of inconclusive.
* Handles equal results such as `7 / 7` and `9 / 9` as green, accounting for
  the native fix behavior observed on iOS 18.5. Result text is limited to
  **App not detected**, or **App detected** with **AppEnumGuard missing**.
* Standardized the tweak and tester identifiers under the reverse-domain
  `cz.kolbi` namespace. Package replacement metadata handles the briefly
  published `kolbi.cz.appenumguard` identifier and the original
  `com.christoph.appenumerationfix` package.
* The SpringBoard-side mitigation remains unchanged and continues to validate
  the private method ABI before installing the hook.

## Assets

* `AppEnumGuard_1.2_rootless_iphoneos-arm64.deb` — conventional rootless
* `AppEnumGuard_1.2_roothide_iphoneos-arm64e.deb` — rootHide
* `AppEnumGuardTester_1.2_sandboxed.ipa` — sandboxed tester

## SHA-256

```text
f416d9b7db95c566312f65d590a9a919124dd195d6fe8d2118287b11a76f34da  AppEnumGuard_1.2_rootless_iphoneos-arm64.deb
677d5c336a3d5ffab42c475677af85b53531133745d1e4345586aa9fef0c17e8  AppEnumGuard_1.2_roothide_iphoneos-arm64e.deb
cc78e8f09b31d0811cf5976ac0e88037afcaed4e05d23cbe1cedfff5163061c1  AppEnumGuardTester_1.2_sandboxed.ipa
```
