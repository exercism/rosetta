#import "WordCount.h"

@interface WordCount ()
@property (strong, nonatomic) NSDictionary<NSString*, NSNumber*>* count;
@end

@implementation WordCount
- (instancetype)initWithString:(NSString *)input {
    self = [super init];
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"\\w+" options:0 error:nil];
    NSCountedSet* stats = [NSCountedSet set];
    [rx enumerateMatchesInString:input options:1 range:NSMakeRange(0, input.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        NSString* w = [input substringWithRange:result.range];
        [stats addObject:w.lowercaseString];
    }];
    NSMutableDictionary* counts = [NSMutableDictionary dictionaryWithCapacity:stats.count];
    for (NSString* key in stats) {
        counts[key] = @([stats countForObject:key]);
    }
    self.count = counts;
    return self;
}
@end
