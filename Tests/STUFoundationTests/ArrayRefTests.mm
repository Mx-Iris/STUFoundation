#import <XCTest/XCTest.h>

#include "stu/ArrayRef.hpp"

@interface ArrayRefTests : XCTestCase
@end

@implementation ArrayRefTests

- (void)testArrayRefSlicesShareStorage {
  int numbers[] = {1, 2, 3, 4, 5};
  stu::ArrayRef<int> array{numbers, 5};

  stu::ArrayRef<int> slice = array[stu::IndexRange<stu::Int>{1, 4}];
  slice[0] = 20;

  XCTAssertEqual(slice.count(), 3);
  XCTAssertEqual(numbers[1], 20);
}

@end
