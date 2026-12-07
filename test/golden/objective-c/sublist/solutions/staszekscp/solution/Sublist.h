//
//  Sublist.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

typedef enum {
    SublistKindEqual,
    SublistKindSublist,
    SublistKindSuperlist,
    SublistKindUnequal
} SublistKind;

@interface SublistExample : NSObject

+ (SublistKind)classifierForFirstList:(NSArray *)firstList andSecondList:(NSArray *)secondList;

@end
