#import <Foundation/Foundation.h>

@interface RunLengthEncoding : NSObject

+ (NSString *)encode:(NSString *)string;
+ (NSString *)decode:(NSString *)string;

@end
