#import <XCTest/XCTest.h>

#include "stu/UniquePtr.hpp"

namespace {

struct DestructionCounter {
  int* destructionCount;

  ~DestructionCounter() {
    *destructionCount += 1;
  }
};

}

@interface UniquePtrTests : XCTestCase
@end

@implementation UniquePtrTests

- (void)testUniquePtrDestroysItsObjectOnce {
  int destructionCount = 0;
  {
    stu::UniquePtr<DestructionCounter> owner{new DestructionCounter{&destructionCount}};
    stu::UniquePtr<DestructionCounter> newOwner{std::move(owner)};
  }

  XCTAssertEqual(destructionCount, 1);
}

@end
