// Compiled as C++, not Objective-C++: proves that these headers do not need Objective-C.
#if __OBJC__
  #error This file must be compiled as plain C++.
#endif

#include "PlainCPlusPlusUsage.hpp"

#include "stu/HashTable.hpp"
#include "stu/IntervalSearchTable.hpp"
#include "stu/SortedIntervalBuffer.hpp"

int countDistinctKeysFromPlainCPlusPlus(const unsigned short* keys, int keyCount) {
  stu::HashTable<stu::UInt16, stu::NoType, stu::Malloc> table{stu::uninitialized};
  table.initializeWithBucketCount(16);
  for (int index = 0; index < keyCount; ++index) {
    const stu::UInt16 key = keys[index];
    table.insert(stu::hash(stu::UInt64{key}), key, [&](stu::UInt16 other) { return other == key; });
  }
  return static_cast<int>(table.count());
}
