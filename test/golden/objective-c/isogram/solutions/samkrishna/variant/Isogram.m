#import "Isogram.h"

@implementation Isogram

+ (BOOL)isIsogram:(NSString *)isogram {
    NSCountedSet *set = [NSCountedSet set];

    for (NSUInteger i = 0; i <= isogram.length; i++) {
        NSString *s = [[NSString stringWithFormat:@"%c", [isogram characterAtIndex:i]] lowercaseString];
        if ([s isEqualToString:@"-"] || [s isEqualToString:@" "]) { continue; }
        [set addObject:s];
    }

    for (NSString *string in set) {
        NSUInteger count = [set countForObject:string];
        if (count > 1) {
            return NO;
        }
    }

    return YES;
}

@end
