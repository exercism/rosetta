#import <Foundation/Foundation.h>

@interface Luhn : NSObject

@property BOOL isValid;

- (Luhn *)initWithString:(NSString *)number;

@end
