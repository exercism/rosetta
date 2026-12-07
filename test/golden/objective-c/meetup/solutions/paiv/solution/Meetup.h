#import <Foundation/Foundation.h>

typedef NS_CLOSED_ENUM(NSInteger, MeetupDayOfWeek) {
    MeetupDayOfWeekSunday = 1,
    MeetupDayOfWeekMonday = 2,
    MeetupDayOfWeekTuesday = 3,
    MeetupDayOfWeekWednesday = 4,
    MeetupDayOfWeekThursday = 5,
    MeetupDayOfWeekFriday = 6,
    MeetupDayOfWeekSaturday = 7,
};

typedef NS_CLOSED_ENUM(NSInteger, MeetupOptions) {
    MeetupOptionsFirst,
    MeetupOptionsSecond,
    MeetupOptionsThird,
    MeetupOptionsFourth,
    MeetupOptionsLast,
    MeetupOptionsTeenth,
};

@interface Meetup : NSObject
- (instancetype)initWithYear:(NSInteger)year andMonth:(NSInteger)month;
- (NSDate*)dayForDayOfWeek:(MeetupDayOfWeek)dayOfWeek andOptions:(MeetupOptions)options;
@end
