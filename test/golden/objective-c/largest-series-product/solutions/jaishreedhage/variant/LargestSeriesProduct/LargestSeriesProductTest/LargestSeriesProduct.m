//
//  LargestSeriesProduct.m
//  LargestSeriesProduct
//
//  Created by Jaishree Dhage on 11/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import "LargestSeriesProduct.h"

@interface LargestSeriesProduct ()

@property (nonatomic,strong,readwrite) NSString *string;

@end

@implementation LargestSeriesProduct

-(instancetype)initWithNumberString:(NSString *)string{
    self = [super init];
    if(self){
        self.string = string;
    }
    return self;
}

-(void) checkGenuinityWithString:(NSString *)string andValue:(NSInteger)value{
    
    if(self.string.length<value)
        @throw [NSException exceptionWithName:@"Invalid String" reason:@"Invalid string 1" userInfo:@{}];
    if(value<0)
        @throw [NSException exceptionWithName:@"Invalid value" reason:@"Invalid" userInfo:@{}];
    NSMutableCharacterSet *set = [NSMutableCharacterSet letterCharacterSet];
    [set formIntersectionWithCharacterSet:[NSMutableCharacterSet alphanumericCharacterSet]];
    if([string rangeOfCharacterFromSet:set].location!=NSNotFound)
        @throw [NSException exceptionWithName:@"Invalid string contents" reason:@"Invalid string 2" userInfo:@{}];
}

-(NSInteger)largestProduct:(NSInteger)value{
    
    [self checkGenuinityWithString:self.string andValue:value];
    
    if(value==0)
        return 1;
    
    NSInteger product = -1, maxSoFar = 1;
    
    for(int i=0;i<self.string.length-value+1;i++){
        for(int j=i;j<=i+value;j++){
            maxSoFar *= [self.string characterAtIndex:j] - '0';
        }
        if(maxSoFar>product)
            product = maxSoFar;
        
        maxSoFar = 1;
        
    }
    return product;
}

@end