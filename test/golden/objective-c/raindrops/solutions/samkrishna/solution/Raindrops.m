#import "Raindrops.h"

@implementation Raindrops

- (instancetype)initWithNumber:(NSUInteger)number {
    if (!(self = [super init])) { return nil; }

    _number = number;

    return self;
}

- (NSString *)sounds {
    NSMutableString *s = [NSMutableString string];
    NSArray<NSNumber *> *factors = @[ @3, @5, @7 ];
    NSArray *sounds = @[ @"Pling", @"Plang", @"Plong" ];

    for (NSUInteger i = 0; i < factors.count; i++) {
        if (self.number % factors[i].integerValue == 0) {
            [s appendString:sounds[i]];
        }
    }

    if (!s.length) {
        [s appendFormat:@"%lu", self.number];
    }

    return [s copy];
}

@end
