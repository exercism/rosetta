#import "CryptoSquare.h"

@interface CryptoSquare ()
@property (strong, nonatomic) NSString* text;
@end

@implementation CryptoSquare
- (instancetype)initWithText:(NSString *)text {
    self = [super init];
    self.text = text;
    return self;
}
- (NSString*)normalizePlaintext {
    NSMutableString* plaintext = [NSMutableString string];
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"[\\p{L}\\p{N}]+" options:0 error:nil];
    NSString* text = self.text.lowercaseString;
    [rx enumerateMatchesInString:text options:0 range:NSMakeRange(0, text.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        [plaintext appendString:[text substringWithRange:result.range]];
    }];
    return plaintext;
}
- (NSInteger)numberOfColumns {
    NSString* plaintext = self.normalizePlaintext;
    return ceil(sqrt(plaintext.length));
}
- (NSArray<NSString*>*)plaintextSegments {
    NSString* plaintext = self.normalizePlaintext;
    NSInteger w = self.numberOfColumns;
    NSMutableArray* segments = [NSMutableArray arrayWithCapacity:w];
    for (NSInteger x = 0; x < plaintext.length; x += w) {
        NSString* segment = [plaintext substringWithRange:NSMakeRange(x, MIN(w, plaintext.length - x))];
        [segments addObject:segment];
    }
    return segments;
}
- (NSString*)cipherText {
    NSArray<NSString*>* segments = self.plaintextSegments;
    NSInteger h = segments.count;
    NSInteger w = segments[0].length;
    NSMutableString* result = [NSMutableString stringWithCapacity:(w * h)];
    for (NSInteger x = 0; x < w; ++x) {
        for (NSInteger y = 0; y < h; ++y) {
            NSString* segment = segments[y];
            if (x < segment.length) {
                NSString* s = [segment substringWithRange:NSMakeRange(x, 1)];
                [result appendString:s];
            }
        }
    }
    return result;
}
- (NSString*)normalizedCipherText {
    NSArray<NSString*>* plaintext = self.plaintextSegments;
    NSString* cipher = self.cipherText;
    NSInteger h = plaintext.count;
    NSMutableArray* segments = [NSMutableArray arrayWithCapacity:h];
    for (NSInteger x = 0; x <= cipher.length; x += h) {
        NSString* segment = [cipher substringWithRange:NSMakeRange(x, MIN(h, cipher.length - x))];
        [segments addObject:segment];
    }
    return [segments componentsJoinedByString:@" "];
}
@end
