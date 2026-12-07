#import "AtbashCipher.h"

@implementation AtbashCipher
+ (NSString *)encode:(NSString *)text {
    NSString* abc = @"0123456789abcdefghijklmnopqrstuvwxyz9876543210";
    NSMutableDictionary* tr = [NSMutableDictionary dictionaryWithCapacity:abc.length];
    [abc enumerateSubstringsInRange:NSMakeRange(0, abc.length - 10) options:(NSStringEnumerationByComposedCharacterSequences) usingBlock:^(NSString* substring, NSRange substringRange, NSRange enclosingRange, BOOL* stop) {
        tr[substring] = [abc substringWithRange:NSMakeRange(abc.length - 1 - substringRange.location, 1)];
    }];
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"[0-9A-Za-z]" options:0 error:nil];
    NSMutableString* encoded = [NSMutableString stringWithCapacity:text.length];
    [rx enumerateMatchesInString:text options:0 range:NSMakeRange(0, text.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        if (encoded.length % 6 == 5) {
            [encoded appendString:@" "];
        }
        NSString* key = [text substringWithRange:result.range].lowercaseString;
        NSString* s = tr[key];
        [encoded appendString:s];
    }];
    return encoded;
}
@end
