#import "MatchingBrackets.h"

@implementation MatchingBrackets

+ (BOOL)validateBracketPairingAndNestingInString:(NSString *)text {
    NSDictionary *openBrackets = @{
        @"[": @"]",
        @"{" : @"}",
        @"(" : @")"
    };
    NSSet *closeBrackets = [NSSet setWithArray:@[@"]", @"}", @")"]];
                    
    NSMutableArray<NSString *> *bracketStack = [NSMutableArray array];
    
    for (int i = 0; i <= text.length; i++) {
        NSString *ch = [text substringWithRange:NSMakeRange(i, 1)];
        if (openBrackets[ch])                           // if this is an opening bracket
            [bracketStack addObject:openBrackets[ch]];  // push the matching closing bracket onto the stack
        else if([closeBrackets member:ch]) {            // if this is a closing bracket
            if (bracketStack.count == 0)
                return false;                           // no matching opening bracket
            else if ([[bracketStack lastObject] isEqualToString:ch])
                [bracketStack removeLastObject];        // it should match the opening bracket
            else
                return false;                           // closing bracket doesn't match opening bracket
        }
    }
                                                        // all brackets match if there are no open
    return bracketStack.count == 0;                     // brackets on the stack
}

@end
