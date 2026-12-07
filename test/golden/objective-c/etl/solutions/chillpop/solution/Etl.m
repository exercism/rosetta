//
//  Etl.m
//  exercism
//
//  Created by Carl Hill-Popper on 3/22/15.
//
//

#import "Etl.h"

@implementation ETL

+ (NSDictionary *)transform:(NSDictionary *)old
{
    NSMutableDictionary *transformed = [NSMutableDictionary dictionary];
    [old enumerateKeysAndObjectsUsingBlock:^(NSNumber *score, NSArray *letters, BOOL *stop) {
        for (NSString *letter in letters) {
            transformed[letter.lowercaseString] = score;
        }
    }];
    return transformed;
}

@end