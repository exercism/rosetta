//
//  PascalsTriangle.m
//  PascalsTriangle
//
//  Created by Jaishree Dhage on 11/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import "PascalsTriangle.h"

@interface PascalsTriangle ()

@property (nonatomic,strong,readwrite) NSArray * rows;
@property (nonatomic,readwrite) NSInteger numberOfRows;

@end

@implementation PascalsTriangle

-(instancetype)initWithNumberOfRows:(NSUInteger)rows{
    self = [super init];
    if(self){
        self.numberOfRows = rows;
        self.rows = [NSArray array];
        [self createTriangle];
    }
    return self;
}

-(void) createTriangle{
    
    if(self.numberOfRows==0)
        return;
    NSMutableArray *triangle = [NSMutableArray array];
    NSMutableArray *triangleRows = [NSMutableArray array];
    [triangleRows addObject:[NSNumber numberWithInt:1]];
    [triangle addObject:triangleRows];
    
    self.rows = triangle;
    if(self.numberOfRows==1)
        return;
    
    triangleRows = [NSMutableArray array];
    [triangleRows addObject:[NSNumber numberWithInt:1]];
    [triangleRows addObject:[NSNumber numberWithInt:1]];
    [triangle addObject:triangleRows];
    
    
    for(int i=2;i<self.numberOfRows;i++){
        triangleRows = [NSMutableArray array];
        [triangleRows addObject:[NSNumber numberWithInt:1]];
        for(int j=1;j<[triangle[i-1] count];j++){
            int value = [triangle[i-1][j] intValue] + [triangle[i-1][j-1] intValue];
            [triangleRows addObject:[NSNumber numberWithInt:value]];
        }
        [triangleRows addObject:[NSNumber numberWithInt:1]];
        [triangle addObject:triangleRows];
    
    }
    
    self.rows = triangle;
    
}

@end