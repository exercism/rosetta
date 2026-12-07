#import "PascalsTriangle.h"

@interface PascalsTriangle ()
@property (strong, nonatomic) NSArray<NSArray<NSNumber*>*>* rows;
@end

@implementation PascalsTriangle
- (instancetype)initWithNumberOfRows:(NSInteger)nrows {
    self = [super init];
    NSMutableArray* rows = [NSMutableArray arrayWithCapacity:nrows];
    for (NSInteger i = 0; i < nrows; ++i) {
        [rows addObject:[self pascalRow:i]];
    }
    self.rows = rows;
    return self;
}
- (NSArray*)pascalRow:(NSInteger)n {
    NSMutableArray<NSNumber*>* row = [NSMutableArray arrayWithCapacity:n+1];
    [row addObject:@1];
    for (NSInteger i = 0; i < n; ++i) {
        NSInteger x = [row[i] integerValue] * (n - i) * (i + 1);
        [row addObject:@(x)];
    }
    return row;
}
@end
