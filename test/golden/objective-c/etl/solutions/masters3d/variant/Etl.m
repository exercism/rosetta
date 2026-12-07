//
//  Etl.m
//  exercismObjc
//
//  Created by Cheyo Jimenez on 4/9/16.
//  Copyright © 2016 Cheyo Jimenez. All rights reserved.
//

#import "Etl.h"

@implementation ETL


+(NSDictionaryStringNumber*)transformTyped:(NSDictionaryNumberArrayString *) input{
    
    NSMutableDictionary<NSString*, NSNumber*> * newDict = [NSMutableDictionary dictionary];
    
    for (NSNumber *numberKey in [input allKeys]) {
        
        NSArrayString * arraywithString = [input objectForKey:numberKey];
        
        for (NSString *each  in arraywithString){
            NSString *eachLowercase = [each uppercaseString];
            [newDict setValue:numberKey forKey:eachLowercase];
            
        }
    }
    
    return newDict;
}

+(NSDictionary *)transform:(NSDictionary *) input{
    return (NSDictionaryStringNumber *)[ETL transformTyped:(NSDictionaryNumberArrayString *) input];
}


@end