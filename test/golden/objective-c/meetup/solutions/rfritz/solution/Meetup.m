#import "Meetup.h"

@implementation Meetup

- (Meetup *)initWithYear:(NSUInteger)year andMonth:(NSUInteger)month {
    self = [super init];
    if (self) {
        self.year = year;
        self.month = month;
    }
    return self;
}

- (NSDate *)dayForDayOfWeek:(MeetupDayOfWeek)dayOfWeek andOptions:(MeetupOptions)meetupOptions {
    NSCalendar *calendar = [NSCalendar calendarWithIdentifier:NSCalendarIdentifierGregorian];
    NSDateComponents *dateFilter = [[NSDateComponents alloc] init];
    dateFilter.calendar = calendar;
    dateFilter.year = self.year;
    dateFilter.month = self.month;
    NSDate *date;
    if (meetupOptions < MeetupOptionsLast) {
        dateFilter.weekday = dayOfWeek;
        dateFilter.weekdayOrdinal = meetupOptions;
        date = [calendar dateFromComponents:dateFilter];
    } else if (meetupOptions == MeetupOptionsLast) {
        // Find the number of days in the month
        NSDate *firstOfMonth = [calendar dateFromComponents:dateFilter];
        NSRange daysInMonth = [calendar rangeOfUnit:NSCalendarUnitDay inUnit:NSCalendarUnitMonth forDate:firstOfMonth];
        // Find the day of the week of the last day of the month
        dateFilter.day = daysInMonth.length;
        NSDate *lastInMonth = [calendar dateFromComponents:dateFilter];
        NSInteger lastWeekday = [calendar component:NSCalendarUnitWeekday fromDate:lastInMonth];
        NSInteger lastWeekNumber = [calendar component:NSCalendarUnitWeekOfMonth fromDate:lastInMonth];
        dateFilter.day = NSDateComponentUndefined;
        dateFilter.weekday = dayOfWeek;
        if (dayOfWeek <= lastWeekday) {
            // it's the week of the last day of the month
            dateFilter.weekOfMonth = lastWeekNumber;
        } else {
            // it's the previous week
            dateFilter.weekOfMonth = lastWeekNumber - 1;
        }
        date = [calendar dateFromComponents:dateFilter];
    } else if (meetupOptions == MeetupOptionsTeenth) {
        for (NSInteger day = 13; day <= 19; day++) {
            dateFilter.day = day;
            date = [calendar dateFromComponents:dateFilter];
            if (dayOfWeek == [calendar component:NSCalendarUnitWeekday fromDate:date])
                break;
        }
    } else {
        [NSException raise:@"badMeetupTime" format:@"Bad meetup time"];
    }
    return date;
}

@end
