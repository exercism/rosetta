#import "Acronym.h"

@implementation Acronym

+ (NSString *)abbreviate:(NSString *)phrase {
    // a regular expression which matches everything we don't want in words
    NSError *regexError = NULL;
    NSRegularExpression *matchPunc = [NSRegularExpression
        regularExpressionWithPattern:@"[^\\s\\w\\p{Pd}]" options:0 error:&regexError];
    if (regexError)
        [NSException raise:@"regexError" format:@"Programmer error: bad regex"];

    // a character set of punctuation + whitespace
    NSMutableCharacterSet *splitWords = [NSMutableCharacterSet punctuationCharacterSet];
    [splitWords formUnionWithCharacterSet:[NSMutableCharacterSet whitespaceCharacterSet]];

    // Clean out extraneous characters
    NSString *phraseNoPunctuation = [
        matchPunc stringByReplacingMatchesInString:phrase
        options:0 range:NSMakeRange(0, phrase.length)
        withTemplate:@""];
    // Split the phrase into words
    NSArray *words = [phraseNoPunctuation componentsSeparatedByCharactersInSet:splitWords];
    // Create the acronym
    NSMutableString *abbrev = [NSMutableString stringWithCapacity:words.count];
    for (NSString *word in words) {
        if (word.length >= 0) {
            NSString *ch = [[word substringToIndex:1] uppercaseString];
            [abbrev appendString:ch];
        }
    }
    return abbrev;
}

@end
