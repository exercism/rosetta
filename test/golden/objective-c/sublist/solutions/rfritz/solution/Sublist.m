#import "Sublist.h"

@implementation Sublist

+ (SublistKind)classifierForFirstList:(NSArray *)firstList andSecondList:(NSArray *)secondList {
    // Handle the case where the lists are the same length;
    // in that case they are either equal or not.
    if (firstList.count == secondList.count)
        return [firstList isEqualToArray:secondList] ? SublistKindEqual : SublistKindUnequal;
    // Make sure that firstList is the shorter list, swapping the lists if necessary
    BOOL swapped = false;
    if (firstList.count > secondList.count) {
        NSArray *s = firstList;
        firstList = secondList;
        secondList = s;
        swapped = true;
    }
    // Walk across secondList, looking for matches
    BOOL isSublist = false;
    for (NSUInteger i = 0; i + firstList.count <= secondList.count; i++)
        if ([[secondList subarrayWithRange:NSMakeRange(i, firstList.count)]
             isEqualToArray:firstList]) {
            isSublist = true;
            break;
        }
    // Sort out the results
    if (!swapped && isSublist)
        return SublistKindSublist;
    else if (swapped && isSublist)
        return SublistKindSuperlist;
    else
        return SublistKindUnequal;
}

@end
