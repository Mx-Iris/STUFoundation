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
  bool otherThreadInstanceIsItsOwnAllocator = false;
  std::thread otherThread{[&] {
    otherThreadInstanceBeforeCreation = stu::ThreadLocalArenaAllocator::instance();
    stu::ThreadLocalArenaAllocator::InitialBuffer<256> otherBuffer;
    stu::ThreadLocalArenaAllocator otherAllocator{stu::Ref{otherBuffer}};
    otherThreadInstanceIsItsOwnAllocator = stu::ThreadLocalArenaAllocator::instance() == &otherAllocator;
  }};
  otherThread.join();

  XCTAssertEqual(stu::ThreadLocalArenaAllocator::instance(), &mainThreadAllocator);
  XCTAssertEqual(otherThreadInstanceBeforeCreation, nullptr);
  XCTAssertTrue(otherThreadInstanceIsItsOwnAllocator);
}

- (void)testTemporaryVectorAllocatesFromTheThreadArena {
  stu::ThreadLocalArenaAllocator::InitialBuffer<1024> buffer;
  stu::ThreadLocalArenaAllocator allocator{stu::Ref{buffer}};

  stu::TempVector<int> vector{stu::MaxInitialCapacity{8}};
  for (int value = 0; value < 8; ++value) {
    vector.append(value);
  }

  // The arena hands out memory from its initial buffer first.
  const char* const bufferStart = reinterpret_cast<const char*>(&buffer);
  const char* const elementsStart = reinterpret_cast<const char*>(vector.begin());
  XCTAssertEqual(vector.count(), 8);
  XCTAssertTrue(elementsStart >= bufferStart && elementsStart + 8 * sizeof(int) <= bufferStart + sizeof(buffer));
}

@end
