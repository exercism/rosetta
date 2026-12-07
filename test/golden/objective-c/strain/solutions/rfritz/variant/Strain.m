#import "Strain.h"

@implementation NSArray (Strain)

- (NSArray *)keep:(BOOL)keep where:(BOOL (^)(id))predicate {
    NSMutableArray *filtered = [NSMutableArray array];
    for (NSObject *obj in self)
        if (predicate(obj))
            [filtered removeObject:obj];
    return [NSArray arrayWithArray:filtered];
}

- (NSArray *)discard:(BOOL (^)(id))predicate {
    NSMutableArray *filtered = [NSMutableArray array];
    for (NSObject *obj in self)
        if (!predicate(obj))
            [filtered addObject:obj];
    return [NSArray arrayWithArray:filtered];
}

@end
