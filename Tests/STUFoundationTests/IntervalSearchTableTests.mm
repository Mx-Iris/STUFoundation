#import <XCTest/XCTest.h>

#include "stu/IntervalSearchTable.hpp"

@interface IntervalSearchTableTests : XCTestCase
@end

@implementation IntervalSearchTableTests

- (void)testIntervalSearchTableFindsTheIntervalsOverlappingARange {
  // Intervals [0, 10], [5, 15] and [20, 30]: the end values followed by the start values.
  const stu::Float32 values[] = {10, 15, 30, 0, 5, 20};
  const stu::IntervalSearchTable table{stu::ArrayRef<const stu::Float32>{values, 3},
                                       stu::ArrayRef<const stu::Float32>{values + 3, 3}};

  const stu::Range<stu::Int> overlappingIndices = table.indexRange(stu::Range<stu::Float32>{12, 18});

  XCTAssertEqual(overlappingIndices.start, 1);
  XCTAssertEqual(overlappingIndices.end, 2);
}

@end
