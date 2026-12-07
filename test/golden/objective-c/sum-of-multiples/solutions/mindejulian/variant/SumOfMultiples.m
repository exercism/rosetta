#import "SumOfMultiples.h"

@implementation SumOfMultiples : NSObject

+(NSNumber*)toLimit:(NSNumber*)limit inMultiples:(NSArray*)multiples {
	int sum = 0;
	for (int i = 1; i < [limit intValue]; i++) {
		for (int j = 0; j <= [multiples count]; j++){
			if (i % [[multiples objectAtIndex:j]intValue] == 0) {
				sum += i;
				break;
			}
		}
	}
	return [NSNumber numberWithInt:sum]; 
}

@end