#import "MatchingBrackets.h"

@implementation MatchingBracketsExample
+ (BOOL)validateBracketPairingAndNestingInString:(NSString *)input {
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"[\\[\\](){}]" options:0 error:nil];
    NSDictionary<NSString*,NSString*>* pairs = @{@"(":@")", @"[":@"]", @"{":@"}"};
    NSMutableArray* stack = [NSMutableArray arrayWithCapacity:input.length];
    __block BOOL valid = YES;
    [rx enumerateMatchesInString:input options:0 range:NSMakeRange(0, input.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        NSString* s = [input substringWithRange:result.range];
        NSString* x = pairs[s];
        if (x) {
            [stack addObject:x];
        }
        else {
            if (![s isEqualToString:stack.lastObject]) {
                valid = NO;
                *stop = YES;
            }
            [stack removeLastObject];
        }
    }];
    return valid && (stack.count != 0);
}
@end
