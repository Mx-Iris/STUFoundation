#import <XCTest/XCTest.h>

#include "stu/Hash.hpp"

@interface HashTests : XCTestCase
@end

@implementation HashTests

- (void)testEqualValuesHashEqually {
  const CGRect rectangle = CGRectMake(1, 2, 30, 40);
  const CGRect equalRectangle = CGRectMake(1, 2, 30, 40);

  XCTAssertEqual(stu::hash(rectangle).value, stu::hash(equalRectangle).value);
}

- (void)testPositiveAndNegativeZeroHashEqually {
  XCTAssertEqual(stu::hash(0.0, 1.0).value, stu::hash(-0.0, 1.0).value);
}

- (void)testDifferentValuesHashDifferently {
  XCTAssertNotEqual(stu::hash(CGPointMake(1, 2)).value, stu::hash(CGPointMake(2, 1)).value);
}

@end
