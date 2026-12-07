#import "PerfectNumbers.h"

@interface NumberClassifier ()
@property (nonatomic, readwrite, assign) NSUInteger number;
@end

@implementation NumberClassifier

- (instancetype)initWithNumber:(NSUInteger)number {
    if (!(self = [super init])) { return nil; }

    _number = number;

    return self;
}

- (NumberClassification)classification {
    NSMutableArray *factors = [NSMutableArray array];

    for (NSUInteger i = 1; i < self.number; i++) {
        if (self.number % i == 0) {
            [factors addObject:@(i)];
        }
    }

    NSArray<NSNumber *> *factorsI = [factors copy];
    NSUInteger aliquot = [[factorsI valueForKeyPath:@"@sum.unsignedIntegerValue"] unsignedIntegerValue];

    if (aliquot == self.number) { return NumberClassificationPerfect; }
    if (aliquot > self.number) { return NumberClassificationAbundant; }
    if (aliquot < self.number) { return NumberClassificationDeficient; }
    return NumberClassificationNone;
}

@end
