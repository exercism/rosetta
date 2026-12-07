#import "Say.h"

@implementation Say
+ (NSString *)say:(NSInteger)number {
    if (number < 0 || number >= 999999999999) { return nil; }
    static dispatch_once_t onceToken;
    static NSNumberFormatter* formatter;
    dispatch_once(&onceToken, ^{
        formatter = [[NSNumberFormatter alloc] init];
        formatter.numberStyle = NSNumberFormatterSpellOutStyle;
    });
    return [formatter stringFromNumber:@(number)];
}
@end
