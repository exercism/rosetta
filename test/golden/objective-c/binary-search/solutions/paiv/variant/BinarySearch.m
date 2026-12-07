#import "BinarySearch.h"

@interface BinarySearch ()
@property (strong, nonatomic) NSArray* list;
@end

@implementation BinarySearch
- (instancetype)initWithArray:(NSArray *)array {
    for (int i = 1; i < array.count; ++i) {
        if ([array[i] integerValue] < [array[i-1] integerValue]) { return nil; }
    }
    self = [super init];
    self.list = array;
    return self;
}
- (NSInteger)searchFor:(NSInteger)value {
    for (NSInteger lo = 0, hi = self.list.count; lo <= hi; ) {
        NSInteger i = lo + (hi - lo) / 2;
        NSInteger x = [self.list[i] integerValue];
        if (x == value) {
            return i;
        }
        if (x < value) {
            lo = i + 1;
        }
        else {
            hi = i;
        }
    }
    return NSNotFound;
}
- (NSInteger)middle {
    return self.list.count / 2;
}
@end
