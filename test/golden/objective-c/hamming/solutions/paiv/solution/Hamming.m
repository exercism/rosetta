#import "Hamming.h"

@implementation Hamming
+ (NSInteger)compute:(NSString *)input against:(NSString *)other {
    NSInteger distance = 0;
    for (NSInteger i = 0; i < input.length; ++i) {
        distance += [input characterAtIndex:i] != [other characterAtIndex:i];
    }
    return distance;
}
@end
