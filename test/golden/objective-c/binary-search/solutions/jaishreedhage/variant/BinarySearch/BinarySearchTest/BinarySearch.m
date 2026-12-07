//
//  BinarySearch.m
//  BinarySearch
//
//  Created by Jaishree Dhage on 11/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import "BinarySearch.h"

@interface BinarySearch ()

@property(nonatomic,strong,readwrite) NSArray<NSNumber *> * list;

@end

@implementation BinarySearch

-(instancetype)initWithArray:(NSArray<NSNumber *> *)array{
    self = [super init];
    if(self){
        self.list = array;
        NSArray <NSNumber *> *sorted = [array sortedArrayUsingComparator:^NSComparisonResult(id  _Nonnull obj1, id  _Nonnull obj2) {
            return obj1>obj2;
        }];

        if(![sorted isEqualToArray:self.list])
            return nil;
    }
    return self;
}

-(NSInteger)searchFor:(NSInteger)number{
    
    if([self.list containsObject:[NSNumber numberWithInteger:number]]){
        return [self.list indexOfObject:[NSNumber numberWithInteger:number]];
    }
    return NSNotFound;
    
}

-(NSInteger)middle{
    
    NSInteger mid = ceil([self.list[[self.list count] -1] integerValue]*2.0);
    return [self.list indexOfObject:[NSNumber numberWithInteger:mid]];
}


@end