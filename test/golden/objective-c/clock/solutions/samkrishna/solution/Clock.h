@import Foundation;

@interface Clock : NSObject

+ (Clock *)clockWithHours:(NSInteger)hours;
+ (Clock *)clockWithHours:(NSInteger)hours minutes:(NSInteger)minutes;
- (Clock *)addMinutes:(NSInteger)minutes;
- (Clock *)subtractMinutes:(NSInteger)minutes;

@end
