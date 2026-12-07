#import "RunLengthEncoding.h"

@implementation RunLengthEncoding
+ (NSString *)encode:(NSString *)input {
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"(.)\\1*" options:0 error:nil];
    NSMutableString* encoded = [NSMutableString string];
    [rx enumerateMatchesInString:input options:0 range:NSMakeRange(0, input.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        NSRange range = result.range;
        if (range.length > 1) {
            NSString* s = [input substringWithRange:NSMakeRange(range.location, 1)];
            [encoded appendFormat:@"%ld%@", range.length, s];
        }
        else {
            NSString* s = [input substringWithRange:range];
            [encoded appendString:s];
        }
    }];
    return encoded;
}
+ (NSString *)decode:(NSString *)input {
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"(\\d+)?(.)" options:0 error:nil];
    NSMutableString* decoded = [NSMutableString string];
    [rx enumerateMatchesInString:input options:0 range:NSMakeRange(0, input.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        NSRange range1 = [result rangeAtIndex:1];
        NSRange range2 = [result rangeAtIndex:2];
        NSString* s = [input substringWithRange:range2];
        if (range1.location != NSNotFound) {
            [decoded appendString:s];
        }
        else {
            NSInteger n = [[input substringWithRange:range1] integerValue];
            for (NSInteger i = 0; i < n; ++i) {
                [decoded appendString:s];
            }
        }
    }];
    return decoded;
}
@end
