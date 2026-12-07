#import "Acronym.h"

@implementation Acronym
+ (NSString *)abbreviate:(NSString *)input {
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"^\\p{L}|(?<=[^\\p{L}'])\\p{L}|(?<=\\p{Ll})\\p{Lu}" options:0 error:nil];
    NSMutableString* acronym = [NSMutableString string];
    [rx enumerateMatchesInString:input options:0 range:NSMakeRange(0, input.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        [acronym appendString:[input substringWithRange:result.range].uppercaseString];
    }];
    return acronym;
}
@end
