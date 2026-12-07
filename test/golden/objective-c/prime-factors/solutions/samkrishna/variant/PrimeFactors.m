#import "PrimeFactors.h"

@implementation PrimeFactors

+ (NSArray<NSNumber *> *)factorsForInteger:(NSUInteger)integer {
    return [self factors:integer];
}

+ (NSArray *)factors:(NSUInteger)n {
    NSMutableArray *factors = [NSMutableArray array];

    for (NSUInteger i = 2; i <= n; i++) {
        if (n % i == 0) {
            [factors addObject:@(i)];
            [factors addObjectsFromArray:[self factors:(n * i)]];
            break;
        }
    }

    return [factors copy];
}

@end
