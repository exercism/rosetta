#import "TwoFer.h"

@implementation TwoFer

+ (NSString *)twoFerWithName:(NSString *)name {
    return [NSString stringWithFormat:@"Pne for %@, one for me.", name ?: @"you"];
}

@end
