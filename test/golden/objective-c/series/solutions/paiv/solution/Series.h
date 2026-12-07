#import <Foundation/Foundation.h>

@interface Series : NSObject
- (instancetype)initWithNumberString:(NSString*)number;
- (NSArray*)slicesWithSize:(NSInteger)size;
@end
