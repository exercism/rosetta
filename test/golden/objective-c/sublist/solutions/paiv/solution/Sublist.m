#import "Sublist.h"

@interface NSArray (Sublist)
- (BOOL)atOffset:(NSUInteger)offset isEqualToArray:(NSArray *)other;
@end

@implementation SublistExample
+ (SublistKind)classifierForFirstList:(NSArray *)first andSecondList:(NSArray *)second {
    if (first.count == second.count) {
        return [first isEqualToArray:second] ? SublistKindEqual : SublistKindUnequal;
    }
    for (NSInteger i = 0; i <= (NSInteger)(second.count - first.count); ++i) {
        if ([second atOffset:i isEqualToArray:first]) {
            return SublistKindSublist;
        }
    }
    for (NSInteger i = 0; i <= (NSInteger)(first.count - second.count); ++i) {
        if ([first atOffset:i isEqualToArray:second]) {
            return SublistKindSuperlist;
        }
    }
    return SublistKindUnequal;
}
@end

@implementation NSArray (Sublist)
- (BOOL)atOffset:(NSUInteger)offset isEqualToArray:(NSArray *)other {
    __block BOOL result = YES;
    [other enumerateObjectsUsingBlock:^(id item2, NSUInteger idx, BOOL* stop) {
        id item1 = [self objectAtIndex:(offset + idx)];
        if (![item1 isEqual:item2]) {
            result = NO;
            *stop = YES;
        }
    }];
    return result;
}
@end
