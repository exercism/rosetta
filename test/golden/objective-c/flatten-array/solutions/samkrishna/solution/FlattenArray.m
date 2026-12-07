#import "FlattenArray.h"

@implementation FlattenArrayExample

+ (NSArray *)flattenArray:(NSArray *)inputArray {
    NSMutableArray *output = [NSMutableArray array];

    for (id element in inputArray) {
        if ([element isKindOfClass:[NSNull class]]) {
            continue;
        }
        else if ([element isKindOfClass:[NSArray class]]) {
            if ([element count] == 0) {
                continue;
            }
            else {
                [output addObjectsFromArray:[self flattenArray:element]];
            }
        }
        else {
            [output addObject:element];
        }
    }

    return [output copy];
}

@end
