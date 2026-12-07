#import <Foundation/Foundation.h>

@interface Series : NSObject

@property NSMutableArray<NSNumber *> *digits;

- (Series *)initWithNumberString:(NSString *)numberString;
- (NSArray *)slicesWithSize:(NSUInteger)size;

@end
