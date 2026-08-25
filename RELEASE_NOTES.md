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
* The SpringBoard-side mitigation remains unchanged and continues to validate
  the private method ABI before installing the hook.

## Assets

* `AppEnumGuard_1.2_rootless_iphoneos-arm64.deb` — conventional rootless
* `AppEnumGuard_1.2_roothide_iphoneos-arm64e.deb` — rootHide
* `AppEnumGuardTester_1.2_sandboxed.ipa` — sandboxed tester

## SHA-256

```text
4311e85e0a0a7c39d78b672c0a7f4a317a7b57198fb51c8f1d5735da7fb79433  AppEnumGuard_1.2_rootless_iphoneos-arm64.deb
61309b8802910e2939ca5d76c15895d1f9bc79e97804f44525556ede088c2611  AppEnumGuard_1.2_roothide_iphoneos-arm64e.deb
a101d39b2971a13559b691b6f5650368a93eeaf11f9fae78e31cbce3cdbb843a  AppEnumGuardTester_1.2_sandboxed.ipa
```
