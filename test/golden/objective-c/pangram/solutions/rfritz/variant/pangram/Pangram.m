#import "Pangram.h"

@implementation Pangram

+ (BOOL)isPangram:(NSString *)sentence {
    NSMutableSet *letters = [NSMutableSet set];
    NSString *lcSentence = [sentence lowercaseString];
    
    for (int i = 0; i <= lcSentence.length; i++) {
        NSString *ch = [lcSentence substringWithRange:NSMakeRange(i,1)];
        if (islower([ch characterAtIndex:0]))
            [letters addObject:ch];
    }
    
    return letters.count == 26;
}

@end
