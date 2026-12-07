#import <Foundation/Foundation.h>

@interface AllYourBase : NSObject

+ (NSArray<NSNumber *> *)outputDigitsForInputBase:(NSInteger)inputBase
                                      inputDigits:(NSArray<NSNumber *> *)inputDigits
                                       outputBase:(NSInteger)outputBase;

@end
