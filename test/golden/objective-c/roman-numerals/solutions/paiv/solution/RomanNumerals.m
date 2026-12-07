#import "RomanNumerals.h"

@implementation RomanNumerals
+ (NSString *)romanNumeralsForValue:(NSInteger)value {
    struct factor {NSInteger d; NSString* k;};
    static struct factor factors[] = {
        {1000, @"M"}, {900, @"CM"}, {500, @"D"}, {400, @"CD"},
        {100, @"C"}, {90, @"XC"}, {50, @"L"}, {40, @"XL"},
        {10, @"X"}, {9, @"IX"}, {5, @"V"}, {4, @"IV"},
        {1, @"I"}, {0}
    };
    NSMutableString* roman = [NSMutableString string];
    for (struct factor* pf = factors; pf->d; ++pf) {
        while (value >= pf->d) {
            value -= pf->d;
            [roman appendString:pf->k];
        }
    }
    return roman;
}
@end
