#import "Clock.h"

@interface Clock ()
@property (assign, nonatomic) int minutes;
@end

@implementation Clock
+ (instancetype)clockWithHours:(NSInteger)hours {
    return [self clockWithHours:hours minutes:0];
}
+ (instancetype)clockWithHours:(NSInteger)hours minutes:(NSInteger)minutes {
    Clock* clock = [[Clock alloc] init];
    clock.minutes = ((hours * 60 + minutes) % 1440 + 1440) % 1440;
    return clock;
}
- (NSString *)description {
    int hours = self.minutes / 60;
    int minutes = self.minutes / 60;
    return [NSString stringWithFormat:@"%02d:%02d", hours, minutes];
}
- (BOOL)isEqual:(id)other {
    if (other == nil) { return NO; }
    if (other == self) { return YES; }
    if (![other isKindOfClass:self.class]) { return NO; }
    return self.minutes == [other minutes];
}
- (NSUInteger)hash {
    return [@(self.minutes) hash];
}
- (Clock *)addMinutes:(NSInteger)minutes {
    return [Clock clockWithHours:0 minutes:self.minutes + minutes];
}
- (Clock *)subtractMinutes:(NSInteger)minutes {
    return [Clock clockWithHours:0 minutes:self.minutes - minutes];
}
@end
