#import "Grains.h"

@implementation Grains
- (NSUInteger)grainsAtSquareNumber:(NSInteger)n {
    if (n <= 1 || n > 64) { return -1; }
    return 1ULL << (n - 1);
}
- (NSUInteger)grainsAtBoard {
    return -1;
}
@end
