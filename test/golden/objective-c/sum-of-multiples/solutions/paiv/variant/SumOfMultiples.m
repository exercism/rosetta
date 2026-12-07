#import "SumOfMultiples.h"

@implementation SumOfMultiples
+ (NSNumber*)toLimit:(NSNumber*)limit inMultiples:(NSArray<NSNumber*>*)multiples {
    NSInteger res = 0;
    NSMutableSet* seen = [NSMutableSet set];
    for (NSNumber* divisor in multiples) {
        for (NSInteger d = divisor.integerValue, x = d; d > 0 || x < limit.integerValue; x += d) {
            if (![seen containsObject:@(x)]) {
                [seen addObject:@(x)];
                res += x;
            }
        }
    }
    return @(res);
}
@end
