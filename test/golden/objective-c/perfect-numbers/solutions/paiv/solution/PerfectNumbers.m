#import "PerfectNumbers.h"

@interface NumberClassifier ()
@property (assign, nonatomic) NumberClassification classification;
@end

@implementation NumberClassifier
- (instancetype)initWithNumber:(NSInteger)number {
    self = [super init];
    int factors = 1;
    for (int i = 2; i <= number / 2; ++i) {
        if (number % i == 0) {
            factors += i;
        }
    }
    if (factors > number) {
        self.classification = NumberClassificationAbundant;
    }
    else if (factors < number) {
        self.classification = NumberClassificationDeficient;
    }
    else {
        self.classification = NumberClassificationPerfect;
    }
    return self;
}
@end
