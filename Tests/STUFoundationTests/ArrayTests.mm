#import <XCTest/XCTest.h>

#include "stu/Array.hpp"

@interface ArrayTests : XCTestCase
@end

@implementation ArrayTests

- (void)testArrayRepeatsAValueForItsCount {
  const stu::Array<int> array{stu::repeat(7, 3)};

  XCTAssertEqual(array.count(), 3);
  XCTAssertEqual(array[0], 7);
  XCTAssertEqual(array[2], 7);
}

- (void)testZeroInitializedArrayStartsWithZeros {
  const stu::Array<int> array{stu::zeroInitialized, stu::Count<stu::Int>{4}};

  XCTAssertEqual(array.count(), 4);
  XCTAssertEqual(array[3], 0);
}

@end
