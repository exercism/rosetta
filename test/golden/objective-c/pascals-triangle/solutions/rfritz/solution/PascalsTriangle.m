#import "PascalsTriangle.h"

@implementation PascalsTriangle

- (PascalsTriangle *)initWithNumberOfRows:(int)nRows {
    self = [super init];
    if (!self)
        return self;
    self.triangle = [NSMutableArray array];
    for (int i = 0; i < nRows; i++) {
        [self.triangle addObject:[NSMutableArray array]];
        if (i == 0) {
            [self.triangle[i] addObject:@1];
        } else {
            NSArray<NSNumber *> *prevRow = self.triangle[i-1];
            for (int j = 0; j < prevRow.count + 1; j++) {
                int newVal;
                if (j == 0)
                    newVal = prevRow[j].intValue;
                else if (j == prevRow.count)
                    newVal = prevRow[j-1].intValue;
                else
                    newVal = prevRow[j-1].intValue + prevRow[j].intValue;
                [self.triangle[i] addObject:[NSNumber numberWithInt:newVal]];
            }
        }
            
    }
    return self;
}

- (NSArray<NSArray<NSNumber *> *> *)rows {
    return self.triangle;
}

@end
