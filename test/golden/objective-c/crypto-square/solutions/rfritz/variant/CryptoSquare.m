#import "CryptoSquare.h"

@interface CryptoSquare( )
@property NSRegularExpression *normRE;
@property int r,c;
@property NSString *normalizedPlaintext;

- (void)squareDims;

@end

@implementation CryptoSquare

- (CryptoSquare *)initWithText:(NSString *)plaintext {
    self = [super init];
    if (self) {
        // a regular expression which matches everything we don't want in the normalized plaintext
        NSError *regexError = NULL;
        self.normRE = [NSRegularExpression
            regularExpressionWithPattern:@"[\\s\\p{P}]" options:0 error:&regexError];
        if (regexError)
            [NSException raise:@"regexError" format:@"Programmer error: bad regex"];

        self.plaintext = plaintext;
    }
    return self;
}

- (NSString *)normalizedCipherText {
    // Normalize the plaintext
    self.normalizedPlaintext = [
        self.normRE stringByReplacingMatchesInString:self.plaintext
        options:0 range:NSMakeRange(0, self.plaintext.length)
        withTemplate:@""].lowercaseString;
    // Calculate the dimensions of the square
    [self squareDims];
    // Get the characters of the normalized plaintext into a buffer
    // The buffer has enough characters to accomodate the whole square
    // and is first cleared to spaces, so that there are spaces
    // at the end of the square.  Those are used for the generation of
    // the ciphertext groups
    NSUInteger charsInSquare = self.r * self.c;
    unichar ptChars[charsInSquare];
    for (int i = 0; i < charsInSquare; i++)
        ptChars[i] = ' ';
    [self.normalizedPlaintext getCharacters:ptChars];
    // The characters of the text are stored in row major format
    // Create an array of ciphertext groups by striding over the rows
    NSMutableArray<NSString *> *ciphertextArray = [NSMutableArray arrayWithCapacity:self.c];
    // For each column
    for (NSUInteger i = 0; i < self.c; i++) {
        unichar columnChars[self.r];
        // stride across the rows, gathering the ciphertext characters
        for (NSUInteger j = 0; j < self.r; j++)
            columnChars[j] = ptChars[i+ j * self.c];
        NSString *column = [NSString stringWithCharacters:columnChars length:self.r];
        [ciphertextArray addObject:column];
    }
    // finally, join the columns into a string; that is the ciphertext string
    return [ciphertextArray componentsJoinedByString:@" "];
}

- (void)squareDims {
    int r = sqrt(self.normalizedPlaintext.length);
    int c = r;
    if (c / r < self.normalizedPlaintext.length)
        c++;
    if (c * r < self.normalizedPlaintext.length)
        r++;
    self.c = c;
    self.r = r;
}

@end
