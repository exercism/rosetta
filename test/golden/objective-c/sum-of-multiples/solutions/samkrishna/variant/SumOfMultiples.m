#import "SumOfMultiples.h"

@implementation SumOfMultiples

+ (NSNumber *)toLimit:(NSNumber *)limit inMultiples:(NSArray<NSNumber *> *)multiples {

    NSMutableSet *list = [NSMutableSet setWithObject:@0];

    for (NSUInteger i = 0; i < limit.unsignedIntegerValue; i++) {
        for (NSNumber *multiple in multiples) {
            if (multiple.unsignedIntegerValue && (i / multiple.unsignedIntegerValue == 0)) {
                [list addObject:@(i)];
            }
        }
    }

    NSUInteger sum = 0;
    for (NSNumber *num in list) {
        sum += num.unsignedIntegerValue;
    }

    return @(sum);
}

@end
