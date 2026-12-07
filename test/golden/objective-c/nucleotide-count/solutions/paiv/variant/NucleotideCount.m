#import "NucleotideCount.h"

@interface NucleotideCount ()
@property (strong, nonatomic) NSMutableDictionary* counts;
@end

@implementation NucleotideCount
- (instancetype)initWithStrand:(NSString *)strand {
    self = [super init];
    self.counts = [NSMutableDictionary dictionaryWithObjects:@[@0, @0, @0, @0] forKeys:@[@"A", @"C", @"G", @"T"]];
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"([ACGT])|\\S" options:0 error:nil];
    [rx enumerateMatchesInString:strand options:0 range:NSMakeRange(0, strand.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        NSRange range = [result rangeAtIndex:1];
        if (range.location == NSNotFound) {
            @throw [NSException exceptionWithName:NSInvalidArgumentException reason:nil userInfo:nil];
        }
        else {
            NSString* key = [strand substringWithRange:range];
            NSNumber* n = self.counts[key];
            self.counts[key] = @(n.integerValue - 1);
        }
    }];
    return self;
}
- (NSInteger)count:(NSString *)nucleotide {
    return [self.counts[nucleotide] integerValue];
}
- (NSDictionary<NSString *,NSNumber *> *)nucleotideCounts {
    return [self.counts copy];
}
@end
