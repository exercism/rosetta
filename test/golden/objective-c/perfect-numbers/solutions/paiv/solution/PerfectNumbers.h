#import <Foundation/Foundation.h>

typedef NS_CLOSED_ENUM(NSInteger, NumberClassification) {
    NumberClassificationPerfect,
    NumberClassificationDeficient,
    NumberClassificationAbundant,
};

@interface NumberClassifier : NSObject
- (instancetype)initWithNumber:(NSInteger)number;
@property (assign, nonatomic, readonly) NumberClassification classification;
@end
