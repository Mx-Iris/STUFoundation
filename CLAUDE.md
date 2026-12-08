# CLAUDE.md

Guidance for agents working in this repository.

## What this is

STUFoundation is a Swift package that ships generic C++ code for Apple
platforms. The code was written by Stephan Tolksdorf for STULabel and was used
in STUTiledLayer before it moved here. STUTiledLayer depends on this package.

## Layout

- `Sources/STUFoundation/include/stu/` — public headers, included as `"stu/<Header>"`.
  Headers include each other by bare name (`#include "Array.hpp"`).
- `Sources/STUFoundation/include/module.modulemap` — Clang modules `stu`,
  `stu_config` and `stu_assert`. Every new header needs a submodule here.
- `Sources/STUFoundation/stu/` — non-inline sources (`.cpp`, `.m`, `.mm`).
- `Tests/STUFoundationTests/` — Objective-C++ XCTest cases.
- `Tools/stu_lldb_formatters.py` — lldb summaries for `stu` types, kept outside the target directory.

## Build and test

```bash
queued-build swift test --scratch-path /Volumes/DerivedData/Agents.noindex/<agent>/SwiftPM/STUFoundation
queued-build xcodebuild build -scheme STUFoundation -destination 'generic/platform=iOS' \
  -derivedDataPath /Volumes/DerivedData/Agents.noindex/<agent>/DerivedData/STUFoundation CODE_SIGNING_ALLOWED=NO
```

Check the other platforms (`iOS Simulator`, `macOS,variant=Mac Catalyst`,
`visionOS`) the same way after changing headers. Builds must stay free of warnings.

## Conventions

- Code that came from STULabel keeps its original names, namespace (`stu`) and
  macro prefix (`STU_`). Change it only where the package cannot compile
  otherwise, and say why in a comment that starts with `STUFoundation:`.
- New code (tests, manifest) uses full, unabbreviated names.
- Write tests in Objective-C++ with XCTest. Swift Testing cannot call these
  templates: Swift does not import move-only C++ types or templated constructors.
- Do not use `unsafeFlags` in `Package.swift`; packages used as remote
  dependencies may not contain them. Silence header warnings with
  `#pragma clang diagnostic` inside the header instead.
- Keep the copyright headers of the original files and the `NOTICE` file.
- Code that only some STULabel-derived project needs (geometry on
  CoreGraphics types, Foundation bridges) does not belong here.
