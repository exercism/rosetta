#import "Gigasecond.h"

@implementation Gigasecond

- (instancetype)initWithStartDate:(NSDate *)startDate {
    if (self = [self init]) {
        self.gigasecondDate = [startDate dateByAddingTimeInterval:1e9];
    }
    return self;
}

@end