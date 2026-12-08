#import <XCTest/XCTest.h>

#include "stu/HashTable.hpp"

#include "PlainCPlusPlusUsage.hpp"

namespace {

using IndexSet = stu::HashTable<stu::UInt16, stu::NoType, stu::Malloc>;

void insertKey(IndexSet& table, stu::UInt16 key) {
  table.insert(stu::hash(stu::UInt64{key}), key, [&](stu::UInt16 other) { return other == key; });
}

bool containsKey(IndexSet& table, stu::UInt16 key) {
  const stu::Optional<stu::UInt16> foundKey =
    table.find(stu::hash(stu::UInt64{key}), [&](stu::UInt16 other) { return other == key; });
  return foundKey && *foundKey == key;
}

}

@interface HashTableTests : XCTestCase
@end

@implementation HashTableTests

- (void)testHashTableFindsInsertedKeys {
  IndexSet table{stu::uninitialized};
  table.initializeWithBucketCount(16);

  insertKey(table, 42);

  XCTAssertTrue(containsKey(table, 42));
  XCTAssertFalse(containsKey(table, 43));
}

- (void)testHashTableGrowsPastItsInitialCapacity {
  IndexSet table{stu::uninitialized};
  table.initializeWithBucketCount(4);

  for (stu::UInt16 key = 0; key < 100; ++key) {
    insertKey(table, key);
  }

  bool everyKeyIsFound = true;
  for (stu::UInt16 key = 0; key < 100; ++key) {
    everyKeyIsFound = everyKeyIsFound && containsKey(table, key);
  }
  XCTAssertEqual(table.count(), 100);
  XCTAssertTrue(everyKeyIsFound);
}

- (void)testHashTableWorksFromPlainCPlusPlus {
  const unsigned short keys[] = {4, 8, 4, 15, 8};

  XCTAssertEqual(countDistinctKeysFromPlainCPlusPlus(keys, 5), 3);
}

@end
