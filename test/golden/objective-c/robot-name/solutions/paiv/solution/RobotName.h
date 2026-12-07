#import <Foundation/Foundation.h>

@interface Robot : NSObject
@property (strong, nonatomic, readonly) NSString* name;
- (void)reset;
@end
