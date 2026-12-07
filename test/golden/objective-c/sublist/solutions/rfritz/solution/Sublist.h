#import <Foundation/Foundation.h>

@interface Sublist : NSObject

typedef NS_CLOSED_ENUM(NSUInteger, SublistKind) {
    SublistKindSuperlist, SublistKindEqual, SublistKindUnequal, SublistKindSublist
};

+ (SublistKind)classifierForFirstList:(NSArray *)firstList andSecondList:(NSArray *)secondList;

@end
