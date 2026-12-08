#import <XCTest/XCTest.h>

#include "stu/RefCounting.hpp"

namespace {

struct CountedObject {
  int referenceCount = 1;
  int* destructionCount;

  explicit CountedObject(int* destructionCount) : destructionCount{destructionCount} {}
  ~CountedObject() { *destructionCount += 1; }
};

}

template <>
struct stu::RefCountTraits<CountedObject> {
  static void incrementRefCount(CountedObject* __nonnull object) {
    object->referenceCount += 1;
  }

  static void decrementRefCount(CountedObject* __nonnull object) {
    object->referenceCount -= 1;
    if (object->referenceCount == 0) {
      delete object;
    }
  }
};

@interface RefCountingTests : XCTestCase
@end

@implementation RefCountingTests

- (void)testReferenceCountedPointerDestroysItsObjectWhenTheLastReferenceGoes {
  int destructionCount = 0;
  {
    const stu::RC<CountedObject> owner{new CountedObject{&destructionCount},
                                       stu::ShouldIncrementRefCount{false}};
    {
      const stu::RC<CountedObject> copy{owner};
      XCTAssertEqual(owner.get()->referenceCount, 2);
    }
    XCTAssertEqual(destructionCount, 0);
  }

  XCTAssertEqual(destructionCount, 1);
}

@end
