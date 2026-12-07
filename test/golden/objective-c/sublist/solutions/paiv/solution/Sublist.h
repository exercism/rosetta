#import <Foundation/Foundation.h>

typedef NS_CLOSED_ENUM(NSInteger, SublistKind) {
    SublistKindUnequal,
    SublistKindEqual,
    SublistKindSublist,
    SublistKindSuperlist,
};

@interface SublistExample : NSObject
+ (SublistKind)classifierForFirstList:(NSArray*)first andSecondList:(NSArray*)second;
@end
