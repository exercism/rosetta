#import "Luhn.h"

@implementation Luhn

- (Luhn *)initWithString:(NSString *)number {
    self = [super init];
    if (!self)
        return self;
    
    NSError *regexError = NULL;
    // RE matches all kinds of spaces
    NSRegularExpression *squeezeRE = [NSRegularExpression
        regularExpressionWithPattern:@"\\s" options:0 error:&regexError];
    if (regexError)
        [NSException raise:@"regexError" format:@"Programmer error: bad regex"];
    // RE matches all strings of only digits and at least two digits
    NSRegularExpression *allDigitsRE = [NSRegularExpression
        regularExpressionWithPattern:@"^\\d\\d+$" options:0 error:&regexError];
    if (regexError)
        [NSException raise:@"regexError" format:@"Programmer error: bad regex"];

    self.isValid = false;
    
    // squeeze all the spaces out of the number
    NSString *squeezedNumber = [
        squeezeRE stringByReplacingMatchesInString:number options:0 range:NSMakeRange(0,number.length) withTemplate:@""];
    // check: is the number actually all digits, and at least two digits?
    if ([allDigitsRE numberOfMatchesInString:squeezedNumber options:0 range:NSMakeRange(0, squeezedNumber.length)] != 1)
        return self;
    
    // Calculate the Lunh check
    bool doubleDigit = false;
    int luhnSum = 0;
    for (NSInteger i = squeezedNumber.length - 1; i >= 0; i --) {
        int digit = [squeezedNumber substringWithRange:NSMakeRange(i, 1)].intValue;
        if (doubleDigit) {
            doubleDigit = false;
            digit *= 2;
            digit = digit > 9 ? digit - 9: digit;
        } else
            doubleDigit = true;
        luhnSum += digit;
    }
    self.isValid = (luhnSum % 10) == 0;
    return self;
}

@end
