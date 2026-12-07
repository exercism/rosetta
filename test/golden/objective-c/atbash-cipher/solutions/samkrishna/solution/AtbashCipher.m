#import "AtbashCipher.h"

@interface NSString (AtbashCipher)
- (NSArray *)charactersAsArray;
@end

@implementation NSString (AtbashCipher)

- (NSArray *)charactersAsArray {
    NSMutableArray *charArray = [NSMutableArray array];
    for (NSUInteger i = 0; i < self.length; i++) {
        [charArray addObject:[NSString stringWithFormat:@"%c", [self characterAtIndex:i]]];
    }
    return [charArray copy];
}

@end

@implementation AtbashCipher

+ (NSString *)encode:(NSString *)target {
    NSString *cipherString = @"abcdefghijklmnopqrstuvwxyz";
    NSArray *cipherArray = [cipherString charactersAsArray];
    NSCharacterSet *punctuationSet = [NSCharacterSet punctuationCharacterSet];
    NSCharacterSet *numberSet = [NSCharacterSet decimalDigitCharacterSet];
    NSCharacterSet *whitespaceSet = [NSCharacterSet whitespaceCharacterSet];
    NSString *sanitizedTarget = [target lowercaseString];
    NSMutableString *encodedString = [NSMutableString string];

    for (NSUInteger i = 0; i < sanitizedTarget.length; i++) {
        unichar cipherChar = [sanitizedTarget characterAtIndex:i];
        NSString *letter = [NSString stringWithFormat:@"%c", cipherChar];

        if ([punctuationSet characterIsMember:cipherChar] || [whitespaceSet characterIsMember:cipherChar]) {
            continue;
        }
        else if ([numberSet characterIsMember:cipherChar]) {
            [encodedString appendString:letter];
        }
        else {
            NSUInteger letterIndex = [cipherArray indexOfObject:letter];
            NSUInteger cipherIndex = 25 - letterIndex;
            NSString *cipherLetter = cipherArray[cipherIndex];
            [encodedString appendString:cipherLetter];
        }
    }

    if (encodedString.length <= 5) {
        return [encodedString copy];
    }

    NSMutableString *groupedString = [NSMutableString string];
    NSString *s = [encodedString copy];

    for (NSUInteger i = 0; i < s.length; i++) {
        [groupedString appendFormat:@"%c", [s characterAtIndex:i]];
        if ((i + 1) % 5 == 0) {
            [groupedString appendString:@" "];
        }
    }

    return [groupedString stringByTrimmingCharactersInSet:whitespaceSet];
}

@end
