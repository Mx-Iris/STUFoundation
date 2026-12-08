#import <XCTest/XCTest.h>

#include "stu/SortedIntervalBuffer.hpp"

@interface SortedIntervalBufferTests : XCTestCase
@end

@implementation SortedIntervalBufferTests

- (void)testSortedIntervalBufferMergesOverlappingIntervals {
  stu::ThreadLocalArenaAllocator::InitialBuffer<1024> arenaBuffer;
  stu::ThreadLocalArenaAllocator allocator{stu::Ref{arenaBuffer}};
  stu::SortedIntervalBuffer<CGFloat> buffer{stu::MaxInitialCapacity{8}};

  buffer.add(stu::Range<CGFloat>{5, 6});
  buffer.add(stu::Range<CGFloat>{0, 2});
  buffer.add(stu::Range<CGFloat>{1, 3});

  const stu::ArrayRef<const stu::Range<CGFloat>> intervals = buffer.intervals();
  XCTAssertEqual(intervals.count(), 2);
  XCTAssertTrue((intervals[0] == stu::Range<CGFloat>{0, 3}));
  XCTAssertTrue((intervals[1] == stu::Range<CGFloat>{5, 6}));
}

- (void)testSortedIntervalBufferDiscardsEmptyIntervals {
  stu::ThreadLocalArenaAllocator::InitialBuffer<1024> arenaBuffer;
  stu::ThreadLocalArenaAllocator allocator{stu::Ref{arenaBuffer}};
  stu::SortedIntervalBuffer<CGFloat> buffer{stu::MaxInitialCapacity{8}};

  buffer.add(stu::Range<CGFloat>{4, 4});

  XCTAssertEqual(buffer.intervals().count(), 0);
}

@end
