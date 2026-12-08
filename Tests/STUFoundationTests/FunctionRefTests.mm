#import <XCTest/XCTest.h>

#include "stu/FunctionRef.hpp"

@interface FunctionRefTests : XCTestCase
@end

@implementation FunctionRefTests

- (void)testFunctionRefCallsTheReferencedLambda {
  const int factor = 3;
  const auto multiply = [&](int value) { return value * factor; };

  const stu::FunctionRef<int(int)> function = multiply;

  XCTAssertEqual(function(5), 15);
}

@end
