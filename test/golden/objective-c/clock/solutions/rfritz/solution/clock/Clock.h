#import <Foundation/Foundation.h>

@interface Clock : NSObject

@property NSInteger time;

+ (Clock *)clockWithHours:(NSInteger)hours minutes:(NSInteger)minutes;
- (Clock *)normalizeTime;
- (BOOL)isEqual:(Clock *)c2;
- (NSString *)description;
- (Clock *)addMinutes:(NSInteger)minutes;
- (Clock *)subtractMinutes:(NSInteger)minutes;

@end
