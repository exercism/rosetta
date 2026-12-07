#import "Meetup.h"

@interface Meetup ()
@property (assign, nonatomic) NSInteger year;
@property (assign, nonatomic) NSInteger month;
@end

@implementation Meetup
- (instancetype)initWithYear:(NSInteger)year andMonth:(NSInteger)month {
    self = [super init];
    self.year = year;
    self.month = month;
    return self;
}
- (NSDate *)dayForDayOfWeek:(MeetupDayOfWeek)dayOfWeek andOptions:(MeetupOptions)options {
    NSCalendar* calendar = [NSCalendar calendarWithIdentifier:NSCalendarIdentifierGregorian];
    NSDateComponents* components = [[NSDateComponents alloc] init];
    components.year = self.year;
    components.month = self.month;
    if (options == MeetupOptionsTeenth) {
        NSDate* firstDay = [calendar dateFromComponents:components];
        NSInteger firstDayWeekday = [calendar components:NSCalendarUnitWeekday fromDate:firstDay].weekday;
        NSInteger day = ((dayOfWeek - firstDayWeekday) % 7 + 7) % 7;
        components.day = day + (day < 5 ? 14 : 7) + 1;
    }
    else {
        NSInteger ordinal;
        switch (options) {
            case MeetupOptionsFirst: ordinal = 1; break;
            case MeetupOptionsSecond: ordinal = 2; break;
            case MeetupOptionsThird: ordinal = 3; break;
            case MeetupOptionsFourth: ordinal = 4; break;
            case MeetupOptionsLast: ordinal = -1; break;
            default: ordinal = 0; break;;
        }
        components.weekdayOrdinal = ordinal;
        components.weekday = dayOfWeek;
    }
    return [calendar dateFromComponents:components];
}
@end
