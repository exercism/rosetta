#import <Foundation/Foundation.h>

@interface Leap : NSObject
- (instancetype)initWithCalendarYear:(NSNumber*)year;
@property (assign, readonly) BOOL isLeapYear;
@end
