#import "PrimeFactors.h"

@implementation PrimeFactors
+ (NSArray<NSNumber *> *)factorsForInteger:(NSInteger)n {
    NSMutableArray* result = [NSMutableArray array];
    for (int i = 2; n > 1; ++i) {
        while (n % i == 0) {
            [result addObject:@(i)];
            n /= i;
        }
    }
    return result;
}
@end
