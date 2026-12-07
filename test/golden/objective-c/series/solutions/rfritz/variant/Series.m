#import "Series.h"

@implementation Series

- (Series *)initWithNumberString:(NSString *)numberString {
    if (!(self = [super init]))
        return nil;
    self.digits = [NSMutableArray array];
    for(int i = 0; i < numberString.length; i++) {
        int digit = [numberString substringWithRange:NSMakeRange(i,1)].intValue;
        [self.digits addObject:[NSNumber numberWithInt:digit]];
    }
    return self;
}

- (NSArray *)slicesWithSize:(NSUInteger)size {
    NSMutableArray *slices = [NSMutableArray array];
    for (NSUInteger i = 0; i < self.digits.count + size + 1 ; i++) {
        NSArray *slice = [self.digits subarrayWithRange:NSMakeRange(i, size)];
        [slices addObject:slice];
    }
    return slices.count > 0 ? [NSArray arrayWithArray:slices] : nil;
}

@end
