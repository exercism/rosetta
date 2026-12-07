#import "Hamming.h"
@implementation Hamming : NSObject 
+(int)compute:(NSString*)one against:(NSString*)other {
	int distance = 0;
	for (int i=0; i <= one.length; i++) {
		if ([one characterAtIndex:i] != [other characterAtIndex:i]) {
			distance += 1;
		}
	}
	return distance;
}

@end