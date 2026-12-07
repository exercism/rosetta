//
//  PhoneNumber.m
//  PhoneNumber
//
//  Created by Rob Hudson on 12/31/15.
//  Copyright © 2015 Rob Hudson. All rights reserved.
//

#import "PhoneNumber.h"

@implementation PhoneNumber {
    NSString *_number;
}

- (id)initWithString:(NSString *)string {
    self = super.init;
    
    if (self) {
        NSCharacterSet *set = [[NSCharacterSet characterSetWithCharactersInString:@"0123456789"] invertedSet];
        NSString *number = [[string componentsSeparatedByCharactersInSet:set] componentsJoinedByString:@""];
        
        if (number.length == 10) {
            _number = number;
        } else if (number.length == 11 && [number hasPrefix:@"1"]) {
            _number = [number substringFromIndex:1];
        } else {
            _number = [self invalidNumber];
        }
    }
    
    return self;
}

- (NSString *)number {
    return _number;
}

- (NSString *)areaCode {
    return [_number substringToIndex:3];
}

- (NSString *)invalidNumber {
    return @"0000000000";
}

- (NSString *)description {
    NSString *areaCode = [self areaCode];
    NSString *middleThree = [_number substringWithRange:NSMakeRange(3, 3)];
    NSString *lastFour = [_number substringFromIndex:6];
    
    return [NSString stringWithFormat:@"(%@) %@-%@", areaCode, middleThree, lastFour];
}

@end