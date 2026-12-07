#import <Foundation/Foundation.h>

@interface Gigasecond : NSObject
- (instancetype) initWithStartDate:(NSDate*)startDate;
@property (strong, readonly) NSDate* gigasecondDate;
@end
