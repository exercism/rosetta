#import "Leap.h"

@interface Leap ()
@property (assign) BOOL isLeapYear;
@end

@implementation Leap
- (instancetype)initWithCalendarYear:(NSNumber*)year {
    self = [super init];
    int n = year.intValue;
    self.isLeapYear = (n % 100 != 0 && n % 4 == 0) || (n % 400 == 0);
    return self;
}
@end
