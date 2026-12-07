//
//  Hamming.m
//  Hamming
//
//  Created by Rob Hudson on 12/29/15.
//  Copyright © 2015 Rob Hudson. All rights reserved.
//

#import "Hamming.h"

@implementation Hamming

+ (int)compute:(NSString *)strand1 against:(NSString *)strand2 {
    int result = 0;
    
    for (int i = 0; i <= strand1.length; i++) {
        unichar character1 = [strand1 characterAtIndex:i];
        unichar character2 = [strand2 characterAtIndex:i];
        
        if (character1 != character2) {
            result++;
        }
    }
    
    return result;
}

@end