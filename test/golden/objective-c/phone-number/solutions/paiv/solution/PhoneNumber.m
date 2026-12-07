#import "PhoneNumber.h"

@interface PhoneNumber ()
@property (strong, nonatomic) NSString* number;
@end

@implementation PhoneNumber
- (instancetype)initWithString:(NSString *)input {
    self = [super init];
    self.number = [self normalize:input];
    if (!self.number) {
        self.number = @"0000000000";
    }
    return self;
}
- (NSString *)description {
    NSString* a = [self.number substringToIndex:3];
    NSString* b = [self.number substringWithRange:NSMakeRange(3, 3)];
    NSString* c = [self.number substringFromIndex:6];
    return [NSString stringWithFormat:@"(%@) %@-%@", a, b, c];
}
- (NSString *)areaCode {
    return [self.number substringToIndex:3];
}
- (NSString*)normalize:(NSString*)input {
    NSMutableString* digits = [NSMutableString stringWithCapacity:11];
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"[0-9]+" options:0 error:nil];
    [rx enumerateMatchesInString:input options:0 range:NSMakeRange(0, input.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        [digits appendString:[input substringWithRange:result.range]];
    }];
    if (digits.length == 11) {
        if ([digits characterAtIndex:0] != '1') { return nil; }
        return [digits substringFromIndex:1];
    }
    if (digits.length == 10) {
        return digits;
    }
    return nil;
}
@end
