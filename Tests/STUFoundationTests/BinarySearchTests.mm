#import <XCTest/XCTest.h>

#include "stu/BinarySearch.hpp"

@interface BinarySearchTests : XCTestCase
@end

@implementation BinarySearchTests

- (void)testBinarySearchFindsTheFirstIndexWhereThePredicateHolds {
  const int values[] = {1, 3, 5, 7, 9};
  const stu::ArrayRef<const int> array{values, 5};

  const auto result = stu::binarySearchFirstIndexWhere(array, [](int value) { return value >= 6; });

  XCTAssertEqual(result.indexOrArrayCount, 3);
}

- (void)testBinarySearchReturnsTheCountWhenThePredicateNeverHolds {
  const int values[] = {1, 3, 5, 7, 9};
  const stu::ArrayRef<const int> array{values, 5};

  const auto result = stu::binarySearchFirstIndexWhere(array, [](int value) { return value > 100; });

  XCTAssertTrue(result.indexIsArrayCount());
}

@end
