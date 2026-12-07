//
//  SublistExample.m
//  Sublist
//
//  Created by Jaishree Dhage on 09/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import "SublistExample.h"

@implementation SublistExample

+(BOOL)classifierForFirstList:(NSArray *)firstList andSecondList:(NSArray *)secondList{
    
    //NOT SURE HOW TO DO
    
    NSUInteger firstLength = [firstList count];
    NSUInteger secondLength = [secondList count];
    for(int i=0;i<[secondList count];i++){
        NSArray *copy = [[NSArray alloc]init];
        [secondList getObjects:copy range:[NSMakeRange(i, secondLength)]];
        if([firstList isEqualToArray:copy])
            return 1;
    }
}

@end