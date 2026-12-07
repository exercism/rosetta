#import "AllYourBase.h"

@implementation AllYourBase

+ (NSArray<NSNumber *> *)outputDigitsForInputBase:(NSInteger)inputBase
                                      inputDigits:(NSArray<NSNumber *> *)inputDigits
                                       outputBase:(NSInteger)outputBase {
    // Validate bases
    if (inputBase < 2 || outputBase < 2)
        [NSException raise:@"badBase" format:@"Bad base"];
    // Validate input digits
    for (NSNumber *digit in inputDigits)
        if (digit.intValue < 0 || digit.intValue >= inputBase)
            [NSException raise:@"badDigit" format:@"Bad input digit"];
    
    // Convert the input digits to a single long
    long value = 0;
    for (NSNumber *digit in inputDigits)
        value = value * inputBase + digit.longValue;
    
    // Convert the long to an array of digits.
    // Do…while is used because the specification requires at least one
    // output digit, so the loop must always be executed at least once.
    NSMutableArray<NSNumber *> *outputDigits = [NSMutableArray array];
    do {
        ldiv_t quotRem = ldiv(value, outputBase);
        [outputDigits insertObject:[NSNumber numberWithLong:quotRem.rem] atIndex:0];
        value = quotRem.quot;
    } while (value != 0);
    
    return outputDigits;
}

@end
