//
//  Series.m
//  practiceTests
//
//  Created by XiaoxiangWu on 2022/10/19.
//

#import <Foundation/Foundation.h>
#import "Series.h"

@implementation Series

-(instancetype) initWithNumberString:(NSString*) input{
    if (self = [super init]){
        self.digits = input;
    }
    return self;
}

-(NSArray*) slicesWithSize:(NSInteger)size{
    NSMutableArray<NSMutableArray<NSNumber*>*>* result;
    if (size <=0 || size > [self.digits length]){
        result = nil;
    } else{
        result = [[NSMutableArray<NSMutableArray<NSNumber*>*> alloc]init];
        
        long index = [self.digits length] - size;
        for (int i=0; i<= index; i++){
            NSMutableArray<NSNumber*>* item = [[NSMutableArray<NSNumber*> alloc]init];
            for (int j=0; j < size; j++){
                NSString* ch = [NSString stringWithFormat:@"%C",[self.digits characterAtIndex:i+j]];
                NSNumber* number = [NSNumber numberWithInt:[ch intValue]];
                [item addObject:number];
            }
            [result addObject:item];
        }
    }
    return result;
}

@end
