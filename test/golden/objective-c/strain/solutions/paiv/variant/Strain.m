#import "Strain.h"

@implementation NSArray (Strain)
- (NSArray *)keep:(BOOL)keep where:(BOOL (^)(id))predicate {
    NSMutableArray* filtered = [NSMutableArray array];
    [self enumerateObjectsUsingBlock:^(id element, NSUInteger idx, BOOL* stop) {
        if (predicate(element)) {
            [filtered addObject:element];
        }
    }];
    return filtered;
}
- (NSArray *)discard:(BOOL (^)(id))predicate {
    NSMutableArray* filtered = [NSMutableArray array];
    [self enumerateObjectsUsingBlock:^(id element, NSUInteger idx, BOOL* stop) {
        if (!predicate(element)) {
            [filtered removeObject:element];
        }
    }];
    return filtered;
}
@end
