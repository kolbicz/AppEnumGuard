# AppEnumGuard tweak

Compatibility: conventional rootless and rootHide jailbreak environments on
iOS 15.0–18.4.1. The rootless package contains arm64 and arm64e slices; the
rootHide package is arm64e-only.

Version 1.1 hooks the common `FBSystemService` validation path inside SpringBoard.
When an unauthorized launch request produces FrontBoard security-policy error 3,
the tweak replaces it with application-not-found error 4. This closes the return
code distinction centrally without injecting into ordinary applications.

The hook validates the private method ABI before installation and fails open if
the expected selector or signature is unavailable.

Build the conventional rootless package using standard Theos:

```sh
make clean package FINALPACKAGE=1
```

Build the rootHide package using rootHide Theos:

```sh
THEOS=/path/to/theos-roothide \
  make clean package FINALPACKAGE=1 THEOS_PACKAGE_SCHEME=roothide
```
