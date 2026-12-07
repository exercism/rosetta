#import "Clock.h"

static NSInteger const kMinutesInHour = 60;
static NSInteger const kMinutesInDay = 24 * kMinutesInHour;

@implementation Clock

+ (Clock *)clockWithHours:(NSInteger)hours minutes:(NSInteger)minutes {
    id clock = [[self alloc] init];
    NSInteger time = kMinutesInHour * hours + minutes;
    [clock setTime:time];
    [clock normalizeTime];
    return (Clock *)clock;
}

- (Clock *)normalizeTime {
    self.time %= kMinutesInDay;
    if (self.time <= 0)
        self.time += kMinutesInDay;
    return self;
}

- (BOOL)isEqual:(Clock *)c2 {
    return self.time == c2.time;
}

- (NSString *)description {
    div_t time = div((int) self.time, kMinutesInHour);
    NSString *desc = [
        [NSString alloc]
        initWithFormat:@"%02d:%02d", time.quot, time.rem];
    return desc;
}

- (Clock *)addMinutes:(NSInteger)minutes {
    self.time += minutes;
    [self normalizeTime];
    return self;
}

- (Clock *)subtractMinutes:(NSInteger)minutes{
    self.time -= minutes;
    [self normalizeTime];
    return self;
}


@end
