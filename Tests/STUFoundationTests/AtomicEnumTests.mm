#import <XCTest/XCTest.h>

#include "stu/AtomicEnum.hpp"

namespace {

enum class Phase : int {
  idle,
  running,
  finished
};

}

@interface AtomicEnumTests : XCTestCase
@end

@implementation AtomicEnumTests

- (void)testAtomicEnumStoresAndLoadsTheEnum {
  stu::AtomicEnum<Phase> phase{Phase::idle};

  phase.store(Phase::finished, std::memory_order_relaxed);

  XCTAssertTrue(phase.load(std::memory_order_relaxed) == Phase::finished);
}

@end
