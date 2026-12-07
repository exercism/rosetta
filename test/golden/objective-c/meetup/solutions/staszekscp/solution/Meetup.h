#import <Foundation/Foundation.h>

typedef enum {
    MeetupDayOfWeekSunday,
    MeetupDayOfWeekMonday,
    MeetupDayOfWeekTuesday,
    MeetupDayOfWeekWednesday,
    MeetupDayOfWeekThursday,
    MeetupDayOfWeekFriday,
    MeetupDayOfWeekSaturday
} DayOfWeek;

typedef enum {
    MeetupOptionsTeenth,
    MeetupOptionsFirst,
    MeetupOptionsSecond,
    MeetupOptionsThird,
    MeetupOptionsFourth,
    MeetupOptionsLast
} MeetupOption;

@interface Meetup : NSObject

@property NSDate *date;

- (id)initWithYear:(int)year andMonth:(int)month;
- (NSDate *)dayForDayOfWeek:(DayOfWeek)day andOptions:(MeetupOption)option;

@end
