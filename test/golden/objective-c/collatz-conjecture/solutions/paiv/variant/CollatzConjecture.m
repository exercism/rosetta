#import "CollatzConjecture.h"

@implementation CollatzConjecture
+ (NSInteger)stepsForNumber:(NSInteger)number {
    if (number < 1) { return NSNotFound; }
    NSInteger steps = 0;
    while (number > 1) {
        ++steps;
        number = (number % 2 == 0) ? (number / 2) : (number / 3 + 1);
    }
    return steps;
}
@end
