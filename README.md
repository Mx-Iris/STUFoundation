# STUFoundation

Generic C++ building blocks for Apple platforms: containers with inline
storage, bounds-checked array references, an optional type that also holds
references, non-allocating function references, arena allocation and more.
The code comes from [STULabel](https://github.com/stephan-tolksdorf/STULabel)
by Stephan Tolksdorf and is kept as it was written. The generic `stu` layer is the
copy that STUTiledLayer carried, which already differed from STULabel in two
ways: headers include each other by bare name instead of `"stu/…"`, and
`Vector`'s move assignment was rewritten to compile with newer compilers. The
changes made here to stand on its own are marked `STUFoundation:` in the
sources and listed in [NOTICE](NOTICE). The code is packaged here so that
several projects can share one copy.

## Contents

| Header | What it provides |
|---|---|
| `stu/Vector.hpp` | `stu::Vector`, a growable array with optional inline storage (an odd number of elements) |
| `stu/Array.hpp` | `stu::Array`, an array whose count is fixed at creation, stored inline or allocated |
| `stu/ArrayRef.hpp` | `stu::ArrayRef`, a bounds-checked view of contiguous elements, with slicing |
| `stu/Optional.hpp` | `stu::Optional`, including optional references |
| `stu/FunctionRef.hpp` | `stu::FunctionRef`, a non-owning, non-allocating callable reference |
| `stu/ArenaAllocator.hpp` | `stu::ArenaAllocator`, bump allocation from an initial buffer plus heap blocks |
| `stu/Allocation.hpp` | Allocator interface and `stu::Malloc` |
| `stu/UniquePtr.hpp` | `stu::UniquePtr` with an optional custom deleter |
| `stu/RefCounting.hpp` | A smart pointer for intrusively reference-counted types |
| `stu/Range.hpp` | `stu::Range`, a half-open interval with geometry helpers |
| `stu/HashTable.hpp`, `stu/Hash.hpp` | An open-addressing hash table with caller-supplied hash codes and equality, and hashing helpers (including `CGPoint`, `CGSize`, `CGRect`) |
| `stu/ThreadLocalAllocator.hpp` | A per-thread arena (`stu::ThreadLocalArenaAllocator`) and the `stu::TempVector` / `stu::TempArray` containers that allocate from it |
| `stu/SortedIntervalBuffer.hpp` | A sorted list of intervals that merges overlapping ones (thread arena required) |
| `stu/IntervalSearchTable.hpp` | Finds the intervals overlapping a range in monotonically increasing interval lists |
| `stu/AtomicEnum.hpp` | `std::atomic` storage for an enum |
| `stu/Iterator.hpp`, `stu/ArrayUtils.hpp`, `stu/BinarySearch.hpp` | Iteration, sorting and search helpers |
| `stu/ScopeGuard.hpp` | `stu::ScopeGuard`, which runs a handler when the scope ends unless dismissed |
| `stu/OptionsEnum.hpp` | Bitwise operators for option set enums |
| `stu/Ref.hpp`, `stu/InOut.hpp`, `stu/Parameter.hpp`, `stu/Dollar.hpp` | Non-null references, in-out arguments, strongly typed parameters and `$`-relative indices |
| `stu/Casts.hpp`, `stu/MinMax.hpp`, `stu/Comparable.hpp`, `stu/TypeTraits.hpp`, `stu/Utility.hpp` | Language utilities |
| `stu/Assert.h`, `stu/Config.h`, `stu/Config.hpp` | Assertions and configuration macros (`STU_`) |
| `stu/NSFoundationSupport.hpp` | Helpers for Foundation types (Objective-C++ only) |

## Requirements

- iOS 13, macOS 10.15, Mac Catalyst 13 or visionOS 1 and later
- C++20 (the package builds its sources as `gnu++20`)
- Files that include `stu/NSFoundationSupport.hpp` must be Objective-C++

## Installation

Add the package with Swift Package Manager:

```swift
.package(url: "https://github.com/Mx-Iris/STUFoundation", .upToNextMinor(from: "0.1.0"))
```

and add the `STUFoundation` product to a target that contains C++ or
Objective-C++ sources. While the version is below 1.0, minor versions may
contain source-breaking changes.

## Usage

Include the headers with the `stu/` prefix:

```cpp
#include "stu/Vector.hpp"

stu::Vector<int, 3> numbers; // up to 3 elements without a heap allocation
numbers.append(1);
```

The headers are also available as Clang modules (`stu`, `stu_config` and
`stu_assert`). Swift cannot use the library directly: Swift's C++
interoperability does not import move-only types such as `stu::Vector`, nor the
templated value constructor of `stu::Optional`.

## Using it next to a binary that contains it

A binary framework can contain its own copy of STUFoundation (STUTiledLayer's
xcframework does: Xcode prelinks the package into the static framework). An app
can still depend on STUFoundation directly as long as it uses the same version
as the binary: the linker then takes each symbol once. Two cases fail:

- linking with `-all_load` or `-force_load` loads both copies and stops with
  duplicate symbols such as `stu::detail::throwBadAlloc()` and
  `_stu_assertion_failed`;
- a different STUFoundation version than the one inside the binary is not
  supported, because the inline templates of both versions end up in one program.

## Debugging

`Tools/stu_lldb_formatters.py` adds lldb summaries for `stu` types. Load it
with `command script import <path>/Tools/stu_lldb_formatters.py`, for example
from `~/.lldbinit`.

## Testing

```bash
swift test
```

The tests are Objective-C++ `XCTestCase` subclasses in `Tests/STUFoundationTests`.

## License

BSD 2-Clause. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
