#import "Triangle.h"

@implementation Triangle
+ (TriangleKind)kindForSides:(CGFloat)a :(CGFloat)b :(CGFloat)c {
    if (a + b < c || a + c < b || b + c < a || a + b + c <= 0) {
        @throw [NSException exceptionWithName:NSInvalidArgumentException reason:nil userInfo:nil];
    }
    if (a == b && a == c) {
        return TriangleKindEquilateral;
    }
    if (a == b || b == c || a == c) {
        return TriangleKindIsosceles;
    }
    return TriangleKindScalene;
}
@end
