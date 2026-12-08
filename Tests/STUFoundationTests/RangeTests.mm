#import <XCTest/XCTest.h>

#include "stu/Range.hpp"

@interface RangeTests : XCTestCase
@end

@implementation RangeTests

- (void)testRangeContainsItsStartButNotItsEnd {
  const stu::Range<int> range{2, 5};

  XCTAssertTrue(range.contains(2));
  XCTAssertFalse(range.contains(5));
}

@end
