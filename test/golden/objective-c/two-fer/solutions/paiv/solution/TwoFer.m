#import "TwoFer.h"

@implementation TwoFer
+ (NSString *)twoFerWithName:(NSString *)name {
    if (!name) {
        name = @"you";
    }
    return [NSString stringWithFormat:@"One for %@, one for me.", name];
}
@end
