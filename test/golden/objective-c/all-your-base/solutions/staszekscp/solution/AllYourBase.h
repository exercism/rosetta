#import <Foundation/Foundation.h>

typedef NSArray<NSNumber *> NumberArray;

@interface AllYourBase : NSObject

+ (NumberArray *)outputDigitsForInputBase:(int)inputBase inputDigits:(NumberArray *)inputDigits outputBase:(int)outputBase;

@end
