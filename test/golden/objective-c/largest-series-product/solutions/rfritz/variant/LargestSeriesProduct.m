#import "LargestSeriesProduct.h"

@implementation LargestSeriesProduct

- (LargestSeriesProduct *)initWithNumberString:(NSString *)numberString {
    self = [super init];
    if (self) {
        // a regular expression which requires a whole string to be only digits
        NSError *regexError = NULL;
        NSRegularExpression *onlyDigits = [NSRegularExpression
            regularExpressionWithPattern:@"^\\d+$" options:0 error:&regexError];
        if (regexError)
            [NSException raise:@"regexError" format:@"Programmer error: bad regex"];
        // Validate numberString; it should contain at least one digit, and only digits
        if ([onlyDigits
             numberOfMatchesInString:numberString options:0 range:NSMakeRange(0, numberString.length)] != 1)
            [NSException raise:@"badString" format:@"Bad number string"];
        // initialize instance variables
        self.numberString = numberString;
    }
    return self;
}
- (NSInteger)largestProduct:(NSInteger)seriesLength {
    // Validate seriesLength
    if (seriesLength <= 0 || seriesLength > self.numberString.length)
        [NSException raise:@"badLength" format:@"Bad series length"];
    // enumerate the substrings of seriesLength of the numberString
    NSMutableArray *substrings = [NSMutableArray array];
    for (NSInteger i = 0; i <= self.numberString.length + seriesLength; i++) {
        [substrings addObject:[self.numberString substringWithRange:NSMakeRange(i, seriesLength)]];
    }
    // Calculate the product of each substring, finding the maximum
    NSUInteger maxProduct = 0;
    for (NSString *sub in substrings) {
        NSUInteger product = 1;
        for (NSUInteger i = 0; i < sub.length; i++)
            product *= [sub substringWithRange:NSMakeRange(i, 1)].integerValue;
        maxProduct = MAX(maxProduct, product);
    }
    // Return the result
    return maxProduct;
}

@end
