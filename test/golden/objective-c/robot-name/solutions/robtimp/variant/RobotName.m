//
//  RobotName.m
//  RobotName
//
//  Created by Rob Hudson on 1/2/16.
//  Copyright © 2016 Rob Hudson. All rights reserved.
//

#import "RobotName.h"

static NSMutableArray *allNames;

@implementation Robot {
    NSString *_name;
}

+ (void)initialize {
    if (!allNames) {
        allNames = [[NSMutableArray alloc] init];
    }
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        _name = [self generateName];
    }
    
    return self;
}

- (void)reset {
    _name = [self generateName];
}

- (NSString *)name {
    NSLog(@"allNames: %@", allNames);
    return _name;
}

- (NSString *)generateName {
    NSMutableString *result = [[NSMutableString alloc] init];
    
    for (int i = 0; i < 2; i++) {
        result = [result stringByAppendingString:[self getRandomCharAsNSString]].mutableCopy;
    }
    
    for (int i = 0; i <= 3; i++) {
        result = [result stringByAppendingString:[NSString stringWithFormat:@"%d", arc4random_uniform(10)]].mutableCopy;
    }
    
    if ([allNames containsObject:result]) {
        result = [self generateName].mutableCopy;
    }
    
    [allNames addObject:result];
    
    return result;
}

- (NSString *)getRandomCharAsNSString {
    return [NSString stringWithFormat:@"%c", arc4random_uniform(26) + 'A'];
}

@end