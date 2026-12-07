#import "Bob.h"

@implementation Bob
- (NSString *)hey:(NSString *)input {
    input = [input stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    
    BOOL hasLetters = [input rangeOfCharacterFromSet:NSCharacterSet.letterCharacterSet].location != NSNotFound;
    BOOL hasLower = [input rangeOfCharacterFromSet:NSCharacterSet.lowercaseLetterCharacterSet].location != NSNotFound;
    
    if (hasLetters && !hasLower) {
        return @"Whoa, chill out!";
    }
    if ([input hasSuffix:@"?"]) {
        return @"Sure.";
    }
    if (input.length == 0) {
        return @"Fine. Be that way!";
    }
    return @"Whatever.";
}
@end
