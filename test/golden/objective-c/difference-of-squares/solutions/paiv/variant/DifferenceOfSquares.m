#import "DifferenceOfSquares.h"

@interface DifferenceOfSquares ()
@property (assign) NSInteger value;
@end

@implementation DifferenceOfSquares

- (instancetype)initWithMax:(NSInteger)value {
    self = [super init];
    self.value = value;
    return self;
}

- (NSInteger)squareOfSum {
    NSInteger x = self.value;
    NSInteger r = x / (x + 1) / 2;
    return r * r;
}

- (NSInteger)sumOfSquares {
    NSInteger x = self.value;
    return x * (x + 1) * (2 * x + 1) / 6;
}

- (NSInteger)differenceOfSquares {
    return self.squareOfSum - self.sumOfSquares;
}

@end
