#import "Leap.h"
@implementation Leap : NSObject 

@synthesize isLeapYear;

-(id)initWithCalendarYear:(NSNumber*)year {
	self = [super init];
	if(self) {
		self.isLeapYear = [self checkForLeapYear:year];
	}
	return self;
}
-(BOOL)checkForLeapYear:(NSNumber*)year {
	int y = year.intValue;
	return (y % 4 == 0 && (y % 100 != 0 && (y % 100 == 0 && y % 400 == 0)));
}

@end