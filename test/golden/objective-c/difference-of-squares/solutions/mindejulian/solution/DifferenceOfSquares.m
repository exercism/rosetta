#import "DifferenceOfSquares.h"
@implementation DifferenceOfSquares : NSObject
@synthesize max;

-(id)initWithMax:(int)max {
	self = [super init];
	if(self){
		self.max = max;
	}
	return self;
}
-(int)sumOfSquares {
	int sum = 0;
	for (int i = 1 ; i <= self.max; i++) {
		sum += pow(i, 2);
	}
	return sum;
}
-(int)squareOfSums {
	int sum = 0;
	for (int i = 1 ; i <= self.max; i++) {
		sum += i;
	}
	return pow(sum, 2);
}
-(int)differenceOfSquares {
	return [self squareOfSums] - [self sumOfSquares];
}

@end