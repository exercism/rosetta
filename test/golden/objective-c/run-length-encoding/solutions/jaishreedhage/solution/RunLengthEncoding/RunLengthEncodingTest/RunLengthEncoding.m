//
//  RunLengthEncoding.m
//  RunLengthEncoding
//
//  Created by Jaishree Dhage on 12/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import "RunLengthEncoding.h"

@implementation RunLengthEncoding

+(NSString *)encode:(NSString *)string{
    
    NSMutableString *encodedString = [NSMutableString string];
    for(int i=0;i<string.length;i++){
        int j = i;
        while(j<string.length && [string characterAtIndex:i] == [string characterAtIndex:j] )
            j++;
        if(j-i>1)
            [encodedString appendFormat:@"%d",(j-i)];
        [encodedString appendFormat:@"%c",[string characterAtIndex:i]];
        i = j-1;
    }
    return encodedString;
    
}

+(NSString *)decode:(NSString *)string{
    
    NSMutableString *decodeString = [NSMutableString string];
    for(int i=0;i<string.length;i++){
        int j = i;
        unichar c = [string characterAtIndex:i];
        if(c >= '0' && c<='9'){
            while(j<string.length && [string characterAtIndex:j]>='0' && [string characterAtIndex:j]<='9'){
                j++;
            }
            NSInteger value = [[string substringWithRange:NSMakeRange(i, j-i)] integerValue];
            for(int k=0;k<value;k++){
                [decodeString appendFormat:@"%c",[string characterAtIndex:j]];
            }
            i=j;
        }
        else
            [decodeString appendFormat:@"%c",c];
    }
    return decodeString;
    
}

@end