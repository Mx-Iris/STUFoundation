# CLAUDE.md

Guidance for agents working in this repository.

## What this is

STUFoundation is a Swift package that ships generic C++ code for Apple
platforms. The code was written by Stephan Tolksdorf for STULabel and was used
in STUTiledLayer before it moved here. STUTiledLayer depends on this package.

## Layout

- `Sources/STUFoundation/include/stu/` — public headers, included as `"stu/<Header>"`.
  Headers mostly include each other by bare name (`#include "Array.hpp"`).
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

- Code that came from STULabel keeps its original names and macro prefix (`STU_`).
  The `stu` layer is the copy STUTiledLayer carried: compared with STULabel it
  already had flattened includes (`"X.hpp"` instead of `"stu/X.hpp"`) and a
  rewritten move assignment in `Vector.hpp` (`Base::allocator() = …`); keep both
  when comparing with or merging from STULabel. Beyond that it is unchanged
  except for the lines marked `STUFoundation:`. The
  components from STULabel's `Internal` directory (`AtomicEnum`, `Hash`,
  `HashTable`, `ThreadLocalAllocator`, `SortedIntervalBuffer`,
  `IntervalSearchTable`) moved from namespace `stu_label` to `stu`, include the
  `stu` headers they use instead of STULabel's `Common.hpp`, and lost the hash
  overload for STULabel's `STUEdgeInsets`; each file says so in a
  `STUFoundation:` comment. Change the code further only where the package
  cannot compile otherwise, and mark the change the same way.
- New code (tests, manifest) uses full, unabbreviated names.
- Write tests in Objective-C++ with XCTest. Swift Testing cannot call these
  templates: Swift does not import move-only C++ types or templated constructors.
- Do not use `unsafeFlags` in `Package.swift`; packages used as remote
  dependencies may not contain them. Silence header warnings with
  `#pragma clang diagnostic` inside the header instead.
- Keep the copyright headers of the original files and the `NOTICE` file.
- Code that only some STULabel-derived project needs (geometry on
  CoreGraphics types, Foundation bridges) does not belong here.
