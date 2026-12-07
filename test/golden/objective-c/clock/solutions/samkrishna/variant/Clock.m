#import "Clock.h"

NSInteger const kHoursPerDay = 24;
NSInteger const kMinutesPerHour = 60;

NSInteger integerMod(NSInteger a, NSInteger N) {
    if (a >= 0) {
        return a % N;
    }
    else {
        NSInteger output = a;
        while (output <= 0) { output += N; }
        return output;
    }
}

NSInteger minutesToHours(NSInteger minutes) {
    return floor((double)minutes / (double)kMinutesPerHour);
}

@interface Clock ()
@property (nonatomic, readwrite, assign) NSInteger hours;
@property (nonatomic, readwrite, assign) NSInteger minutes;
@end

@implementation Clock

- (instancetype)init {
    if (!(self = [super init])) { return nil; }
    _hours = 0;
    _minutes = 0;
    return self;
}

+ (Clock *)clockWithHours:(NSInteger)hours {
    Clock *c = [Clock clockWithHours:hours minutes:0];
    return c;
}

+ (Clock *)clockWithHours:(NSInteger)hours minutes:(NSInteger)minutes {
    Clock *c = [[Clock alloc] init];
    c.hours = integerMod((hours + minutesToHours(minutes)), kHoursPerDay);
    c.minutes = integerMod(minutes, kMinutesPerHour);
    return c;
}

- (NSString *)description {
    NSString *d = [NSString stringWithFormat:@"%02ld:%02ld", self.hours, self.minutes];
    return d;
}

- (BOOL)isEqual:(id)object {
    BOOL result = NO;

    if ([object isKindOfClass:[Clock class]]) {
        Clock *other = (Clock *)object;
        result = [self.description isEqualToString:other.description];
    }

    return result;
}

- (Clock *)addMinutes:(NSInteger)minutes {
    return [Clock clockWithHours:self.hours minutes:self.minutes + minutes];
}

- (Clock *)subtractMinutes:(NSInteger)minutes {
    return [self addMinutes:(-1 * minutes)];
}

@end
