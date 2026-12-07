#import "Grains.h"

@implementation Grains

- (unsigned long long)grainsAtSquareNumber:(NSInteger)number {
    if (number < 1 || number > 64) { return -1; }
    NSDecimalNumber *two = [NSDecimalNumber decimalNumberWithDecimal:[@2 decimalValue]];
    NSDecimalNumber *answer = [two decimalNumberByRaisingToPower:(number - 1)];
    return answer.unsignedLongLongValue;
}

- (unsigned long long)grainsAtBoard {
    unsigned long long answer = 0;

    for (NSUInteger i = 1; i <= 64 ; i++) {
        answer += [self grainsAtSquareNumber:i];
    }

    return answer;
}

@end
