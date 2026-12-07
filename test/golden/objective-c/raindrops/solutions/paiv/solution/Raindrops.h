#import <Foundation/Foundation.h>

@interface Raindrops : NSObject
- (instancetype)initWithNumber:(NSInteger)number;
@property (strong, nonatomic, readonly) NSString* sounds;
@end
