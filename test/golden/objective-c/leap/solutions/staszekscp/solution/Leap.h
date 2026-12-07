#import <Foundation/Foundation.h>

@interface Leap : NSObject

@property BOOL isLeapYear;

-(id)initWithCalendarYear:(NSNumber *)year;

@end