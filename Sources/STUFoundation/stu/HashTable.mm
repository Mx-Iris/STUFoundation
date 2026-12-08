// Copyright 2017–2018 Stephan Tolksdorf
// STUFoundation: moved from STULabel's namespace stu_label to stu.

#import "HashTable.hpp"

namespace stu {

template class HashTable<UInt16, NoType, Malloc>;
template class HashTable<UInt16, NoType, ThreadLocalAllocatorRef>;

}
