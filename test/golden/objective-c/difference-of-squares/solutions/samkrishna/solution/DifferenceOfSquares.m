#import "DifferenceOfSquares.h"

@implementation DifferenceOfSquares

- (instancetype)initWithMax:(NSUInteger)max
{
    if (!(self = [super init])) { return nil; }

    _max = max;

    return self;
}

- (NSUInteger)sumOfSquares
{
    NSMutableArray *squares = [NSMutableArray array];

    for (NSUInteger i = 1; i <= self.max; i++) {
        [squares addObject:@(i * i)];
    }

    NSUInteger sum = 0;
    for (NSNumber *n in [squares copy]) {
        sum += n.unsignedIntegerValue;
    }

    return sum;
}

- (NSUInteger)squareOfSum
{
    NSUInteger sum = (self.max * (self.max + 1)) / 2;
    return (sum * sum);
}

- (NSUInteger)differenceOfSquares
{
    return self.squareOfSum - self.sumOfSquares;
}


@end
