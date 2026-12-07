//
//  Leap.m
//  exercism
//
//  Created by Carl Hill-Popper on 3/22/15.
//
//

#import "Leap.h"

@interface Year ()

@property (nonatomic) NSInteger year;

@end

@implementation Year

- (instancetype)initWithCalendarYear:(NSNumber *)year
{
    self = [super init];
    if (self) {
        _year = [year integerValue];
    }
    return self;
}

- (BOOL)isLeapYear
{
    BOOL leap = self.year % 4 == 0;
    if (self.year % 100 == 0) {
        leap = self.year % 400 == 0;
    }
    return leap;
}

@end