#import "Luhn.h"

@interface Luhn ()
@property (assign, nonatomic) BOOL isValid;
@end

@implementation Luhn
- (instancetype)initWithString:(NSString *)input {
    self = [super init];
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"([0-9])|[^ ]" options:0 error:nil];
    __block NSInteger sum1 = 0, sum2 = 0, count = 0;
    static const int luhn[] = {0, 2, 4, 6, 8, 1, 3, 5, 7, 9};
    [rx enumerateMatchesInString:input options:0 range:NSMakeRange(0, input.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        NSRange range1 = [result rangeAtIndex:1];
        if (range1.location != NSNotFound) {
            NSInteger x = [[input substringWithRange:range1] integerValue];
            sum1 += (count % 2) ? luhn[x] : x;
            sum2 += (count % 2) ? x : luhn[x];
            ++count;
        }
        else {
            count = 0;
            *stop = YES;
        }
    }];
    self.isValid = (count > 1) && ((count % 2 ? sum1 : sum2) % 10 == 0);
    return self;
}
@end
