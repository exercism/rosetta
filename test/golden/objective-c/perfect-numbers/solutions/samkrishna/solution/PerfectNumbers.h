@import Foundation;

typedef NS_ENUM(NSUInteger, NumberClassification) {
    NumberClassificationNone = 0,
    NumberClassificationPerfect,
    NumberClassificationDeficient,
    NumberClassificationAbundant
};

@interface NumberClassifier : NSObject

@property (nonatomic, readonly, assign) NumberClassification classification;

- (instancetype)initWithNumber:(NSUInteger)number;

@end
