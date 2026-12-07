#import "CollatzConjecture.h"

@implementation CollatzConjecture

+ (NSUInteger)stepsForNumber:(NSInteger)number {
    if (number == 1) {
        return 0;
    }
    else if (number <= 0) {
        return NSNotFound;
    }

    NSUInteger stepCount = 0;
    NSUInteger result = number;

    while (result >= 1) {
        if (result % 2 == 0) {
            result /= 2;
        }
        else {
            result = (3 * result) + 1;
        }

        stepCount++;
    }

    return stepCount;
}

@end
