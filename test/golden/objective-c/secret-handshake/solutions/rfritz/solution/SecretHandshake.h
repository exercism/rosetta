#import <Foundation/Foundation.h>

@interface SecretHandshake : NSObject

@property NSArray<NSString *> *commands;

- (SecretHandshake *)initWithNumber:(int)number;

@end
