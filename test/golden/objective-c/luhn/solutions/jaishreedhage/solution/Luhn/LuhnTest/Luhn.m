//
//  Luhn.m
//  Luhn
//
//  Created by Jaishree Dhage on 12/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import "Luhn.h"

@interface Luhn ()

@property (nonatomic,readwrite) BOOL isValid;

@end

@implementation Luhn

-(instancetype)initWithString:(NSString *)string{
    self = [super init];
    if(self){
        self.isValid = [self checkValidity:string];
    }
    return self;
}

-(BOOL) checkValidity:(NSString *) string{
    
    string = [[string componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceCharacterSet]] componentsJoinedByString:@""];
    
    if(string.length <= 1)
        return false;
    
    NSMutableCharacterSet *set = [NSMutableCharacterSet letterCharacterSet];
    [set formUnionWithCharacterSet:[NSMutableCharacterSet punctuationCharacterSet]];
    if([string rangeOfCharacterFromSet:set].location!=NSNotFound)
        return false;
    
    for(int i=string.length-2;i>=0;i-=2){
        NSInteger n = [string characterAtIndex:i] - '0';
        n = n*2>9?(n*2-9):n*2;
        string = [string stringByReplacingCharactersInRange:NSMakeRange(i, 1) withString:[NSString stringWithFormat:@"%lu",n]];
    }
        
    NSInteger sum = 0;
    for(int i=0;i<string.length;i++){
        sum += [string characterAtIndex:i] - '0';
    }
    if(sum%10!=0)
        return false;
    return true;
    
}

@end