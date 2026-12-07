#import <Foundation/Foundation.h>

@interface WordCount : NSObject
- (instancetype)initWithString:(NSString*)input;
@property (strong, nonatomic, readonly) NSDictionary<NSString*, NSNumber*>* count;
@end
