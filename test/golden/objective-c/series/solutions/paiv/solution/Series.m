#import "Series.h"

@interface Series ()
@property (strong, nonatomic) NSArray<NSNumber*>* elements;
@end

@implementation Series
- (instancetype)initWithNumberString:(NSString *)number {
    self = [super init];
    NSMutableArray* elements = [NSMutableArray arrayWithCapacity:number.length];
    [number enumerateSubstringsInRange:NSMakeRange(0, number.length) options:(NSStringEnumerationByComposedCharacterSequences) usingBlock:^(NSString* substring, NSRange substringRange, NSRange enclosingRange, BOOL* stop) {
        [elements addObject:@(substring.integerValue)];
    }];
    self.elements = elements;
    return self;
}
- (NSArray *)slicesWithSize:(NSInteger)size {
    if (size > self.elements.count) { return nil; }
    NSMutableArray* result = [NSMutableArray array];
    NSInteger r = self.elements.count - size;
    for (int i = 0; i <= r; ++i) {
        NSArray* slice = [self.elements subarrayWithRange:NSMakeRange(i, size)];
        [result addObject:slice];
    }
    return result;
}
@end
