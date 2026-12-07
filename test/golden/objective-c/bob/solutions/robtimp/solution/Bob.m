//
//  Bob.m
//  Bob
//
//  Created by Rob Hudson on 12/29/15.
//  Copyright © 2015 Rob Hudson. All rights reserved.
//

#import "Bob.h"

@implementation Bob

- (NSString *)hey: (NSString *)input {
    if ([[input uppercaseString] isEqualToString:input] && ![[input lowercaseString] isEqualToString:input]) {
        return @"Whoa, chill out!";
    }
    
    if ([[input stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]] isEqualToString:@""]) {
        return @"Fine. Be that way!";
    }
    
    if ([input hasSuffix:@"?"]) {
        return @"Sure.";
    }
    
    return @"Whatever.";
}

@end