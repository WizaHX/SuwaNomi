# Current progress

Updated: 2026-12-05. Working on `main`; stable-baseline conversion is uncommitted. No build, commit or push performed during this conversion.

## Current change

- Replaced server source with stable `v2.4.2373` (`9f8cc818b`) and WebUI with stable `v20260929.01` (`41443eaba`). Previous preview ancestry remains in Git history, but preview multi-user implementation is removed from the working source.
- Reapplied the same-ID migration and WebUI fixes. Migration now uses stable's chapter read fields, keeping the highest-read cutoff, original manga ID/preferences, destination chapter data and cleanup behavior. Adapted download guards and tests to stable APIs. Backup implementation/schema/serializers match upstream stable.
- About reports upstream baseline `v2.4.2373`, build type Stable, and `SuwaNomi (<short commit>)`. Upstream stable update comparison uses the baseline, not the combined repository commit count. Bundled WebUI revision records `r3518` plus the custom commit.
- Docker remains pinned to upstream stable v2.4.2373, Java 25.0.5.1+2, with matching AMD64/ARM64 environment settings. No additional custom Java override.
- GitHub workflow now runs migration and backup tests before building and smoke-testing the image. No local compilation/tests were run, as requested.

## Validation and next step

- Static comparison against stable tags limits remaining differences to migration/custom WebUI integration, build identity and focused test support. Backup code, database schema/migrations and authentication implementation are stable upstream files.
- Follow-up review corrected the local-source API test to count read chapters separately from total chapters; the initial stable adaptation had contradictory assertions. No further integration defect found by static review.
- Shell syntax and focused diff checks passed. Full diff whitespace check reports only whitespace already present in upstream stable's changelog and upstream CI file. Compilation, tests and runtime behavior require GitHub validation.
- Review/commit the conversion, run the GitHub workflow, then test startup, WebView, migration both ways and backup restore using fresh test storage.
- Do not point this stable image at the previous preview database: preview has newer multi-user schema migrations. Export a backup from the old image, restore into fresh stable storage and keep the old storage until verified.
- Previous migration, backup round-trip and slim-image tests passed before this conversion; they do not validate the current code. Raspberry Pi ARM64 and WebView cookie sharing remain unverified; batch migration testing is deferred.
