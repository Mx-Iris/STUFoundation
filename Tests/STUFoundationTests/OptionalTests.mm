#import <XCTest/XCTest.h>

#include "stu/Optional.hpp"

@interface OptionalTests : XCTestCase
@end

@implementation OptionalTests

- (void)testOptionalWithoutValueIsFalse {
  const stu::Optional<int> value = stu::none;

  XCTAssertFalse(value);
}

- (void)testOptionalStoresAndReplacesItsValue {
  stu::Optional<int> value{5};

  value = 7;

  XCTAssertEqual(*value, 7);
}

@end
