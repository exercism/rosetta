#import <Foundation/Foundation.h>

// The numbering is chosen to be consistent with the day-of-week numbering
// of the NSDateComponents Foundation class
typedef NS_CLOSED_ENUM(NSUInteger, MeetupDayOfWeek) {
    MeetupDayOfWeekSunday = 1, MeetupDayOfWeekMonday, MeetupDayOfWeekTuesday, MeetupDayOfWeekWednesday,
    MeetupDayOfWeekThursday, MeetupDayOfWeekFriday, MeetupDayOfWeekSaturday,
};

// First, Second, Third, and Fourth are chosen to be consistent with NSDateComponents's
// ordinal numbering; Last and Teenth have to be computed, since NSDateComponents doesn't
// provide ways of representing these
typedef NS_ENUM(NSUInteger, MeetupOptions) {
    MeetupOptionsFirst = 1, MeetupOptionsSecond, MeetupOptionsThird, MeetupOptionsFourth,
    MeetupOptionsLast = 11, MeetupOptionsTeenth
};

@interface Meetup : NSObject

@property NSUInteger year, month;

- (Meetup *)initWithYear:(NSUInteger)year andMonth:(NSUInteger)month;
- (NSDate *)dayForDayOfWeek:(MeetupDayOfWeek)dayOfWeek andOptions:(MeetupOptions)meetupOptions;

@end
