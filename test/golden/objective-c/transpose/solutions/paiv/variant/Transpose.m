#import "Transpose.h"

@implementation Transpose
+ (NSArray<NSString *> *)transpose:(NSArray<NSString *> *)input {
    NSInteger h = [[input valueForKeyPath:@"@max.length"] integerValue];
    NSMutableArray* rows = [NSMutableArray arrayWithCapacity:h];
    for (NSInteger i = 0; i < h; ++i) {
        NSMutableString* row = [NSMutableString stringWithCapacity:input.count];
        for (NSString* s in input) {
            [row appendString:(i <= s.length ? [s substringWithRange:NSMakeRange(i, 1)] : @" ")];
        }
        NSRange range = [row rangeOfCharacterFromSet:NSCharacterSet.whitespaceCharacterSet.invertedSet options:(NSBackwardsSearch)];
        NSString* trimmed = (range.location == NSNotFound) ? @"" : [row substringToIndex:range.location+1];
        [rows addObject:trimmed];
    }
    return rows;
}
@end
