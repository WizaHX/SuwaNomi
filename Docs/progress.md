# Current progress

Updated: 2026-12-05. On local `main`, merged latest upstream server stable `v2.4.2373` (`9f8cc818b`) as `3f101da60`. Latest stable WebUI `v20260929.01` (`41443eaba`) is already in our history; its subtree pull made no changes. Existing preview ancestry and SuwaNomi changes are retained. Nothing pushed during this update.

The server conflict in `JavalinSetup.kt` was resolved by retaining upstream CSRF protection and our existing suspend user-context calls. Backup tests were adapted to upstream's temporary-file return type; backup format and serializers are unchanged. Local compilation/tests were stopped at the owner's request; use GitHub for builds, not this machine. Diff checks passed.


Static post-merge review: no additional integration defect found in authentication/session handling, WebView token handling, temporary-file callers, or migration wiring. No conflict markers found; diff and shell syntax checks passed. GitHub publishing builds artifacts and smoke-tests startup/API presence, but does not run the unit-test suite. Compilation and runtime behavior after this merge remain unverified.

## Verified

- Same-ID migration works repeatedly in both directions through the WebUI, preserves the read cutoff and deletes old downloaded chapters. Source-result cache and navigation-ID fixes are included.
- Database snapshot: no orphaned records across 27 foreign-key relationships and no duplicate manga source/URL pairs; manga 49's chapters and read status were consistent.
- Server checks: 29 migration/API and backup tests plus style checks passed. Client type, lint, production build and focused migration checks passed.
- Published AMD64 image: backup restore, WebView page loading and migration passed. A SuwaNomi backup also restored successfully into upstream stable v2.4.2366.
- Slim image tested locally on AMD64 with existing data: startup, WebView, repeated migration and container recreation passed. Disk usage dropped from 2.48 GB to 2.13 GB; compressed content from 848 MB to 684 MB.

## Next

- Push the upstream merge and run the GitHub workflow; this update has not completed compilation or tests locally. Previous validation above predates this merge.
- Commit the Docker runtime update before the GitHub build: `Dockerfile` now pins upstream stable v2.4.2373 (index `7e25953e143c`), Java 25.0.5.1+2, and upstream memory-management environment settings. AMD64/ARM64 registry configurations match; final-stage environment exactly matches both. Java 21 remains the upstream compilation target. WebView uses upstream-packaged JetBrains JCEF libraries, not a SuwaNomi Java override; the merged JCEF dependency matches stable. No local build was run.
- Test the published slim image on the Raspberry Pi's ARM64 OS.
- WebView cookie sharing remains unverified. Batch migration testing is deferred at the owner's request.
