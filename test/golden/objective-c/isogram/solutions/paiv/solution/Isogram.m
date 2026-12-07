#import "Isogram.h"

@implementation Isogram
+ (BOOL)isIsogram:(NSString *)word {
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"\\p{L}" options:0 error:nil];
    __block BOOL flag = YES;
    NSMutableSet* seen = [NSMutableSet set];
    [rx enumerateMatchesInString:word options:0 range:NSMakeRange(0, word.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        NSString* s = [word substringWithRange:result.range].lowercaseString;
        if ([seen containsObject:s]) {
            flag = NO;
            *stop = YES;
        }
        [seen addObject:s];
    }];
    return flag;
}
@end
