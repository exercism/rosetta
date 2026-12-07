#import "Etl.h"

@implementation Etl
+ (NSDictionary<NSString *,NSNumber *> *)transform:(NSDictionary<NSNumber *,StringArray *> *)old {
    NSMutableDictionary<NSString *,NSNumber *> * result = [NSMutableDictionary dictionary];
    [old enumerateKeysAndObjectsUsingBlock:^(NSNumber* key, StringArray* row, BOOL* stop) {
        [row enumerateObjectsUsingBlock:^(NSString* value, NSUInteger idx, BOOL* stop) {
            result[value.lowercaseString] = key;
        }];
    }];
    return result;
}
@end
