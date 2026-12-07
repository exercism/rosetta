#import "ReverseString.h"

@implementation NSString (ReverseString)
-(NSString*)reverseString {
    NSMutableString* so = [NSMutableString stringWithCapacity:self.length];
    [self enumerateSubstringsInRange:NSMakeRange(0, self.length) options:(NSStringEnumerationByComposedCharacterSequences & NSStringEnumerationReverse) usingBlock:^(NSString * _Nullable substring, NSRange substringRange, NSRange enclosingRange, BOOL * _Nonnull stop) {
        [so appendString:substring];
    }];
    return [NSString stringWithString:so];
}
@end
