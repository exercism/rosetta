#import "ScrabbleScore.h"

@interface ScrabbleScore ()
@property (assign, nonatomic) NSInteger score;
@end

@implementation ScrabbleScore
+ (NSInteger)score:(NSString *)word {
    //                          A  B  C  D  E  F  G  H  I  J  K  L  M  N  O  P  Q  R  S  T  U  V  W  X  Y  Z
    static const int value[] = {1, 3, 3, 2, 1, 4, 2, 4, 1, 8, 5, 1, 3, 1, 1, 3, 10, 1, 1, 1, 1, 4, 4, 8, 4, 10};
    if (!word) { return 0; }
    word = word.lowercaseString;
    NSRegularExpression* rx = [NSRegularExpression regularExpressionWithPattern:@"[a-z]" options:0 error:nil];
    __block int score = 0;
    [rx enumerateMatchesInString:word options:0 range:NSMakeRange(0, word.length) usingBlock:^(NSTextCheckingResult* result, NSMatchingFlags flags, BOOL* stop) {
        NSString* s = [word substringWithRange:result.range];
        unichar x = [s characterAtIndex:0];
        score += value[x - 'a'];
    }];
    return score;
}
- (instancetype)initWithWord:(NSString *)word {
    self = [super init];
    self.score = [self.class score:word];
    return self;
}
@end
