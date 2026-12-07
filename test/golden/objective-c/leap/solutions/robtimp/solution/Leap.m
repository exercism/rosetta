//
//  Leap.m
//  Leap
//
//  Created by Rob Hudson on 1/2/16.
//  Copyright © 2016 Rob Hudson. All rights reserved.
//

#import "Leap.h"

@implementation Year {
    BOOL _isLeapYear;
}

- (instancetype)initWithCalendarYear:(NSNumber *)year
{
    self = [super init];
    if (self) {
        int yearInt = [year intValue];
        if (yearInt % 400 == 0) {
            _isLeapYear = true;
        } else if (yearInt % 100 == 0) {
            _isLeapYear = false;
        } else if (yearInt % 4 == 0) {
            _isLeapYear = true;
        } else {
            _isLeapYear = false;
        }
    }
    return self;
}

- (BOOL)isLeapYear {
    return _isLeapYear;
}

@end