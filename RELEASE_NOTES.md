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
* Standardized the tweak and tester identifiers under the `kolbi.cz` namespace.
  Package replacement metadata preserves upgrades from `cz.kolbi.appenumguard`
  and the original `com.christoph.appenumerationfix` package.
* The SpringBoard-side mitigation remains unchanged and continues to validate
  the private method ABI before installing the hook.

## Assets

* `AppEnumGuard_1.2_rootless_iphoneos-arm64.deb` — conventional rootless
* `AppEnumGuard_1.2_roothide_iphoneos-arm64e.deb` — rootHide
* `AppEnumGuardTester_1.2_sandboxed.ipa` — sandboxed tester

## SHA-256

```text
62eb065e7b5d1eee3d4b416ebc6e06e54bfc95ad578a5985f7aba79aa8038f3c  AppEnumGuard_1.2_rootless_iphoneos-arm64.deb
097b17d7bc6589892cd1e65885093f41d5587efa6c79df16565c1a2965396fd8  AppEnumGuard_1.2_roothide_iphoneos-arm64e.deb
b94a8d3f9d21b93cb02e3a6845c85a9b9016cefd96b073a2b6abc1f6bc3fd4e6  AppEnumGuardTester_1.2_sandboxed.ipa
```
