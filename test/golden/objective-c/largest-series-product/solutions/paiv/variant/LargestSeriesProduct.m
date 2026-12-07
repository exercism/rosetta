#import "LargestSeriesProduct.h"

@interface LargestSeriesProduct ()
@property (assign, nonatomic) NSString* digits;
@end

@implementation LargestSeriesProduct
- (instancetype)initWithNumberString:(NSString *)input {
    self = [super init];
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"[^0-9]" options:0 error:nil];
    id invalid = [rx firstMatchInString:input options:0 range:NSMakeRange(0, input.length)];
    if (invalid) {
        @throw [NSException exceptionWithName:NSInvalidArgumentException reason:nil userInfo:nil];
    }
    self.digits = input;
    return self;
}
- (NSInteger)largestProduct:(NSInteger)span {
    if (span > self.digits.length) {
        @throw [NSException exceptionWithName:NSInvalidArgumentException reason:nil userInfo:nil];
    }
    NSUInteger best = 0;
    for (NSInteger i = 0; i + span <= self.digits.length; ++i) {
        NSUInteger product = 1;
        for (NSInteger j = 0; j < span; ++j) {
            NSInteger x = [self.digits characterAtIndex:(i + j)] - '0';
            product *= x;
        }
        if (product >= best) {
            best = product;
        }
    }
    return best;
}
@end
