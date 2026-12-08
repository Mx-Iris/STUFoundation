#import <XCTest/XCTest.h>

#include "stu/ScopeGuard.hpp"

@interface ScopeGuardTests : XCTestCase
@end

@implementation ScopeGuardTests

- (void)testScopeGuardRunsItsHandlerOnScopeExit {
  int handlerCallCount = 0;
  {
    stu::ScopeGuard guard{[&] { handlerCallCount += 1; }};
  }

  XCTAssertEqual(handlerCallCount, 1);
}

- (void)testDismissedScopeGuardDoesNotRunItsHandler {
  int handlerCallCount = 0;
  {
    stu::ScopeGuard guard{[&] { handlerCallCount += 1; }};
    guard.dismiss();
  }

  XCTAssertEqual(handlerCallCount, 0);
}

@end
