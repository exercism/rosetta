#import "Anagram.h"

@interface Anagram ()
@property (strong, nonatomic) NSString* input;
@property (strong, nonatomic) NSCountedSet<NSString*>* inputStats;
@end

@implementation Anagram
- (instancetype)initWithString:(NSString *)input {
    self = [super init];
    self.input = input;
    self.inputStats = [self collect:input];
    return self;
}
- (NSArray<NSString *> *)match:(NSArray<NSString *> *)words {
    NSMutableArray* result = [NSMutableArray arrayWithCapacity:words.count];
    for (NSString* word in words) {
        if (word.length == self.input.length && [word caseInsensitiveCompare:self.input] == NSOrderedSame) {
            NSCountedSet* stats = [self collect:word];
            if ([stats isEqual:self.inputStats]) {
                [result addObject:word];
            }
        }
    }
    return result;
}
- (NSCountedSet<NSString*>*)collect:(NSString*)string {
    string = string.lowercaseString;
    NSCountedSet<NSString*>* stats = [NSCountedSet set];
    [string enumerateSubstringsInRange:NSMakeRange(0, string.length) options:(NSStringEnumerationByComposedCharacterSequences) usingBlock:^(NSString* substring, NSRange substringRange, NSRange enclosingRange, BOOL* stop) {
        [stats addObject:substring];
    }];
    return stats;
}
@end
