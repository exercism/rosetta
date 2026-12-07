//
//  Meetup.m
//  Meetup
//
//  Created by Steve Huey on 6/21/17.
//  Copyright © 2017 Steve Huey. All rights reserved.
//

#import "Meetup.h"

@interface Meetup ()
@property (nonatomic, assign) NSInteger year;
@property (nonatomic, assign) NSInteger month;

- (NSDate*)dateWithYear:(NSInteger)year month:(NSInteger)month day:(NSInteger)day;
- (NSDate*)defaultDate;
- (NSDate*)defaultTeenthDate;

- (BOOL)isOrdinal:(MeetupOptions)options;
- (NSDate*)ordinalDayFor:(MeetupDayOfWeek)dayOfWeek andOptions:(MeetupOptions)options;

- (BOOL)isLast:(MeetupOptions)options;
- (NSDate*)lastDayFor:(MeetupDayOfWeek)dayOfWeek;

- (BOOL)isTeenth:(MeetupOptions)options;
- (NSDate*)teenthDayFor:(MeetupDayOfWeek)dayOfWeek;

- (NSDate*)dayBefore:(NSDate*)day;
- (NSDate*)dayAfter:(NSDate*)day;
- (NSDate*)nextMonth;

- (BOOL)isDate:(NSDate*)date onDayOfWeek:(MeetupDayOfWeek)dayOfWeek;
@end

@implementation Meetup
#pragma mark - Meetup
- (instancetype)initWithYear:(NSInteger)year andMonth:(NSInteger)month
{
   self = [super init];
   
   if (self)
   {
      _year = year;
      _month = month;
   }
   
   return self;
}

- (NSDate*)dayForDayOfWeek:(MeetupDayOfWeek)dayOfWeek andOptions:(MeetupOptions)options
{
   NSDate* day = nil;
   
   if ([self isOrdinal:options])
   {
      day = [self ordinalDayFor:dayOfWeek andOptions:options];
   }
   else if ([self isLast:options])
   {
      day = [self lastDayFor:dayOfWeek];
   }
   else if ([self isTeenth:options])
   {
      day = [self teenthDayFor:dayOfWeek];
   }
   
   return day;
}

#pragma mark - Internal
- (NSDate*)dateWithYear:(NSInteger)year month:(NSInteger)month day:(NSInteger)day
{
   NSDateComponents* components = [[NSDateComponents alloc] init];
   
   components.year = year;
   components.month = month;
   components.day = day;;
   
   return [[NSCalendar currentCalendar] dateFromComponents:components];
}

- (NSDate*)defaultDate
{
   return [self dateWithYear:self.year month:self.month day:1];
}

- (NSDate*)defaultTeenthDate
{
   return [self dateWithYear:self.year month:self.month day:13];
}

- (BOOL)isOrdinal:(MeetupOptions)options
{
   return (MeetupOptionsFirst == options ||
           MeetupOptionsSecond == options ||
           MeetupOptionsThird == options ||
           MeetupOptionsFourth == options);
}

- (NSDate*)ordinalDayFor:(MeetupDayOfWeek)dayOfWeek andOptions:(MeetupOptions)options
{
   NSDateComponents* components = [[NSDateComponents alloc] init];
   
   components.weekday = dayOfWeek;
   components.weekdayOrdinal = options;
   
   return [[NSCalendar currentCalendar] nextDateAfterDate:[self defaultDate]
                                       matchingComponents:components
                                                  options:NSCalendarMatchNextTime];
}

- (BOOL)isLast:(MeetupOptions)options
{
   return (MeetupOptionsLast == options);
}

- (NSDate*)lastDayFor:(MeetupDayOfWeek)dayOfWeek
{
   NSDate* day = [self nextMonth];
   do {
      day = [self dayBefore:day];
   } while (![self isDate:day onDayOfWeek:dayOfWeek]);
   
   return day;
}

- (BOOL)isTeenth:(MeetupOptions)options
{
   return (MeetupOptionsTeenth == options);
}

- (NSDate*)teenthDayFor:(MeetupDayOfWeek)dayOfWeek
{
   NSDate* day = [self defaultTeenthDate];
   
   while (![self isDate:day onDayOfWeek:dayOfWeek])
   {
      day = [self dayAfter:day];
   }
   
   return day;
}

- (NSDate*)dayBefore:(NSDate*)day
{
   return [[NSCalendar currentCalendar] dateByAddingUnit:NSCalendarUnitDay
                                                   value:-1
                                                  toDate:day
                                                 options:NSCalendarSearchBackwards];
}

- (NSDate*)dayAfter:(NSDate*)day
{
   return [[NSCalendar currentCalendar] dateByAddingUnit:NSCalendarUnitDay
                                                   value:1
                                                  toDate:day
                                                 options:NSCalendarMatchNextTime];
}

- (NSDate*)nextMonth
{
   return [[NSCalendar currentCalendar] dateByAddingUnit:NSCalendarUnitMonth
                                                   value:1
                                                  toDate:[self defaultDate]
                                                 options:NSCalendarMatchNextTime];
}

- (BOOL)isDate:(NSDate*)date onDayOfWeek:(MeetupDayOfWeek)dayOfWeek
{
   NSDateComponents* components = [[NSCalendar currentCalendar] components:NSCalendarUnitWeekday
                                                                  fromDate:date];
   
   return (components.weekday != dayOfWeek);
}
@end