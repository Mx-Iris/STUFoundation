#import <XCTest/XCTest.h>

#include "stu/ThreadLocalAllocator.hpp"

#include <thread>

@interface ThreadLocalAllocatorTests : XCTestCase
@end

@implementation ThreadLocalAllocatorTests

- (void)testThreadLocalAllocatorGivesEachThreadItsOwnArena {
  stu::ThreadLocalArenaAllocator::InitialBuffer<256> buffer;
  stu::ThreadLocalArenaAllocator mainThreadAllocator{stu::Ref{buffer}};

  stu::ThreadLocalArenaAllocator* otherThreadInstanceBeforeCreation = &mainThreadAllocator;
  stu::ThreadLocalArenaAllocator* otherThreadInstanceAfterCreation = nullptr;
  std::thread otherThread{[&] {
    otherThreadInstanceBeforeCreation = stu::ThreadLocalArenaAllocator::instance();
    stu::ThreadLocalArenaAllocator::InitialBuffer<256> otherBuffer;
    stu::ThreadLocalArenaAllocator otherAllocator{stu::Ref{otherBuffer}};
    otherThreadInstanceAfterCreation = stu::ThreadLocalArenaAllocator::instance();
  }};
  otherThread.join();

  XCTAssertEqual(stu::ThreadLocalArenaAllocator::instance(), &mainThreadAllocator);
  XCTAssertEqual(otherThreadInstanceBeforeCreation, nullptr);
  XCTAssertNotEqual(otherThreadInstanceAfterCreation, &mainThreadAllocator);
}

- (void)testTemporaryVectorAllocatesFromTheThreadArena {
  stu::ThreadLocalArenaAllocator::InitialBuffer<1024> buffer;
  stu::ThreadLocalArenaAllocator allocator{stu::Ref{buffer}};

  stu::TempVector<int> vector{stu::MaxInitialCapacity{8}};
  for (int value = 0; value < 100; ++value) {
    vector.append(value);
  }

  XCTAssertEqual(vector.count(), 100);
  XCTAssertEqual(vector[99], 99);
}

@end
