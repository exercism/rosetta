#import <Foundation/Foundation.h>

@interface Luhn : NSObject

@property BOOL isValid;

- (id)initWithString:(NSString *)string;

@end
