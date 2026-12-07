#import <Foundation/Foundation.h>

@interface Luhn : NSObject
- (instancetype)initWithString:(NSString*)input;
@property (assign, nonatomic, readonly) BOOL isValid;
@end
