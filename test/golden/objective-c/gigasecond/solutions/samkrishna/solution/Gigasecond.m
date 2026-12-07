#import "Gigasecond.h"

NSTimeInterval const gigaseconds = 1000000000.0;

@interface Gigasecond ()
@property (nonatomic, readwrite, strong) NSDate *startDate;
@end

@implementation Gigasecond

- (instancetype)initWithStartDate:(NSDate *)date
{
    if (!(self = [super init])) { return nil; }

    self.startDate = date;

    return self;
}

- (NSDate *)gigasecondDate
{
    return [self.startDate dateByAddingTimeInterval:gigaseconds];
}

@end
