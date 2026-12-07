#import "RNATranscription.h"

@implementation RNATranscription
- (NSString *)rnaFromDNAStrand:(NSString *)strand {
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"([ACGT])|\\S" options:0 error:nil];
    NSDictionary* tr = @{@"A":@"U", @"C":@"G", @"G":@"C", @"T":@"A"};
    __block NSMutableString* rna = [NSMutableString stringWithCapacity:strand.length];
    [rx enumerateMatchesInString:strand options:0 range:NSMakeRange(0, strand.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        NSRange range = [result rangeAtIndex:1];
        if (range.location == NSNotFound) {
            *stop = YES;
            rna = nil;
        }
        else {
            NSString* key = [strand substringWithRange:range];
            [rna appendString:tr[key]];
        }
    }];
    return rna;
}
@end
