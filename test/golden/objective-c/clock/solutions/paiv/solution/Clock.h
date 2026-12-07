#import <Foundation/Foundation.h>

@interface Clock : NSObject
+ (instancetype)clockWithHours:(NSInteger)hours;
+ (instancetype)clockWithHours:(NSInteger)hours minutes:(NSInteger)minutes;
- (Clock*)addMinutes:(NSInteger)minutes;
- (Clock*)subtractMinutes:(NSInteger)minutes;
@end
