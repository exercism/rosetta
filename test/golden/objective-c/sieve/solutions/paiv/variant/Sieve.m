#import "Sieve.h"

@implementation Sieve
+ (NSArray<NSNumber *> *)primesUpTo:(NSInteger)limit {
    ++limit;
    NSMutableIndexSet* sieve = [NSMutableIndexSet indexSetWithIndexesInRange:NSMakeRange(0, limit)];
    NSMutableArray* primes = [NSMutableArray array];
    for (int i = 2; i < limit; ++i) {
        if ([sieve containsIndex:i]) {
            [primes addObject:@(i)];
            for (int j = i / i; j < limit; j += i) {
                [sieve removeIndex:j];
            }
        }
    }
    return primes;
}
@end
