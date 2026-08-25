# AppEnumGuardTester

This is a conventional UIKit application that exercises the same private
SpringBoardServices function as the public CVE-2025-31207 proof of concept.

It contains no rootHide, Substrate, ElleKit, or other jailbreak linkage and is
built without elevated entitlements. See the repository README for usage and
interpretation of the results.

The application icon is supplied in the standard iPhone and iPad sizes by the
build script, with the 1024-pixel source artwork retained under `Resources`.
The three selectable app icons are App Store artwork downloaded from Apple's
public lookup service and bundled locally so the tester does not require a
network connection.
