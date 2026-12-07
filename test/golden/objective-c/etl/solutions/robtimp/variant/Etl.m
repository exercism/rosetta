//
//  Etl.m
//  Etl
//
//  Created by Rob Hudson on 1/2/16.
//  Copyright © 2016 Rob Hudson. All rights reserved.
//

#import "Etl.h"

@implementation ETL

+ (NSDictionary *)transform:(NSDictionary *)data {
    NSMutableDictionary *result = [[NSMutableDictionary alloc] init];
    
    for (NSNumber *key in data) {
        NSArray *letters = [data objectForKey:key];
        for (NSString *letter in letters) {
            [result setObject:key forKey:[letter uppercaseString]];
        }
    }
    
    return result;
}

@end