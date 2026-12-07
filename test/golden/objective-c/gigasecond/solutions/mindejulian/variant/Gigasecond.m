#import "Gigasecond.h"
@interface Gigasecond (){

}
@end

@implementation Gigasecond : NSObject

-(instancetype)initWithStartDate:(NSDate*)startDate {
	self = [super init];
	if (self) {
		_gigasecondDate = [startDate dateByAddingTimeInterval: 1000000001];
	}
	return self;
}

@end