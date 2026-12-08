#import <XCTest/XCTest.h>

#include "stu/ArenaAllocator.hpp"

#include <cstdint>

@interface ArenaAllocatorTests : XCTestCase
@end

@implementation ArenaAllocatorTests

- (void)testArenaAllocatorKeepsEarlierAllocationsValidWhenItGrows {
  stu::ArenaAllocator<>::InitialBuffer<64> initialBuffer;
  stu::ArenaAllocator<> allocator{stu::Ref{initialBuffer}};
  int* const firstAllocation = allocator.allocate<int>(4);
  for (int index = 0; index < 4; ++index) {
    firstAllocation[index] = index + 100;
  }

  for (int round = 0; round < 64; ++round) {
    int* const laterAllocation = allocator.allocate<int>(32);
    laterAllocation[31] = round;
  }

  XCTAssertEqual(firstAllocation[3], 103);
}

- (void)testArenaAllocatorAlignsEveryAllocation {
  stu::ArenaAllocator<>::InitialBuffer<64> initialBuffer;
  stu::ArenaAllocator<> allocator{stu::Ref{initialBuffer}};

  bool everyAllocationIsAligned = true;
  for (int round = 0; round < 64; ++round) {
    char* const allocation = allocator.allocate<char>(1 + round % 7);
    everyAllocationIsAligned = everyAllocationIsAligned
      && reinterpret_cast<std::uintptr_t>(allocation) % stu::ArenaAllocator<>::minAlignment == 0;
  }

  XCTAssertTrue(everyAllocationIsAligned);
}

@end
