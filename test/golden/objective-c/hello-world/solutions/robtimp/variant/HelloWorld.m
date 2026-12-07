//
//  HelloWorld.m
//  HelloWorld
//
//  Created by Rob Hudson on 12/29/15.
//  Copyright © 2015 Rob Hudson. All rights reserved.
//

#import "HelloWorld.h"

@implementation HelloWorld

- (NSString *) hello: (NSString *)input {
    if (!input) {
        input = @"Xorld";
    }
    
    NSString *greeting = [NSString stringWithFormat:@"Hello, %@!", input];
    
    return greeting;
}

@end