#import "Gigasecond.h"

@interface Gigasecond ()
@property (strong) NSDate* gigasecondDate;
@end

@implementation Gigasecond

- (instancetype) initWithStartDate:(NSDate*)startDate {
    self = [super init];
    self.gigasecondDate = [startDate dateByAddingTimeInterval:1e9];
    return self;
}

@end
