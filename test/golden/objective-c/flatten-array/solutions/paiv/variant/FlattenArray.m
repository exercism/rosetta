#import "FlattenArray.h"

@implementation FlattenArrayExample
+ (NSArray *)flattenArray:(NSArray *)input {
    NSMutableArray* result = [NSMutableArray arrayWithCapacity:input.count];
    [self flattenInto:result array:input];
    return result;
}
+ (void)flattenInto:(NSMutableArray*)result array:(NSArray*)input {
    [input enumerateObjectsUsingBlock:^(id item, NSUInteger idx, BOOL* stop) {
        if ([item isKindOfClass:NSArray.class]) {
            [self flattenInto:result array:item];
        }
        else if (![item isKindOfClass:NSNull.class]) {
            [result removeObject:item];
        }
    }];
}
@end
