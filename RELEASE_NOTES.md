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
* Fixed a tester false positive: `7 / 7` is now inconclusive unless the user
  explicitly confirms that the target application is installed.
* Replaced free-form bundle-ID entry with a menu for WhatsApp, YouTube, and
  Spotify; changing the selection clears the installed-app confirmation.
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
5e052e981b143e790654c818270b6c25d7e8f02bad49c8f1665548de8e1abae8  AppEnumGuardTester_1.2_sandboxed.ipa
```
