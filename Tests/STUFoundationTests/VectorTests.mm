#import <XCTest/XCTest.h>

#include "stu/Vector.hpp"

@interface VectorTests : XCTestCase
@end

@implementation VectorTests

- (void)testAppendingBeyondTheEmbeddedCapacityKeepsEveryElement {
  stu::Vector<int, 3> vector;
  for (int value = 0; value < 10; ++value) {
    vector.append(value * 10);
  }

  XCTAssertEqual(vector.count(), 10);
  XCTAssertEqual(vector[0], 0);
  XCTAssertEqual(vector[9], 90);
}

- (void)testRemovingElementsShrinksTheCount {
  stu::Vector<int> vector;
  vector.append(1);
  vector.append(2);
  vector.append(3);

  vector.removeLast();

  XCTAssertEqual(vector.count(), 2);
  XCTAssertEqual(vector[1], 2);
}

@end
