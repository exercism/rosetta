
#import <Foundation/Foundation.h>

@interface Gigasecond : NSObject
{
    NSDate *startDate;
    NSTimeInterval gigasecond;
}   

-(id)initWithStartDate:(NSDate *)date;
-(NSDate *)gigasecondDate;

@end