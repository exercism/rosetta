#import "Say.h"

@implementation Say

+ (NSString *)say:(long)number {
    if (number <= 0 || number >= (long)1e12)
        return nil;
    NSNumberFormatter *speaker = [[NSNumberFormatter alloc] init];
    speaker.numberStyle = NSNumberFormatterSpellOutStyle;
    return [speaker stringFromNumber:@(number)];
}

@end
