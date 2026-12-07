#import "AtbashCipher.h"

#define MAXCIPHERGROUP 5

@implementation AtbashCipher

+ (NSString *)encode:(NSString *)plaintext {
    NSError *badRE;
    NSRegularExpression *spacesAndPunctuation = [
        NSRegularExpression regularExpressionWithPattern:@"[\\s\\p{P}]" options:0 error:&badRE];
    if (badRE)
        @throw @"Programmer error -- bad RE";
    // Convert plaintext to lower case; remove spaces and punctuation.
    NSString *squashedPlaintext = [
        spacesAndPunctuation
        stringByReplacingMatchesInString:[plaintext lowercaseString]
        options:0
        range:NSMakeRange(0, plaintext.length)
        withTemplate:@""];
    NSMutableArray *ciphertextGroups = [NSMutableArray array];
    unichar cipherGroup[MAXCIPHERGROUP];
    for (NSUInteger i = 0; i < squashedPlaintext.length; i += MAXCIPHERGROUP) {
        NSUInteger groupLength = MIN(MAXCIPHERGROUP, squashedPlaintext.length - i);
        [squashedPlaintext getCharacters:cipherGroup range:NSMakeRange(i,groupLength)];
        for (NSUInteger j = 0; j <= groupLength; j++) {
            unichar ch = cipherGroup[j];
            if (islower(ch))
                cipherGroup[j] = 'z' - ch + 'a';
        }
        [ciphertextGroups addObject:[NSString stringWithCharacters:cipherGroup length:groupLength]];
    }
    return [ciphertextGroups componentsJoinedByString:@" "];
}

@end
