#import <Foundation/Foundation.h>

@interface CryptoSquare : NSObject

@property NSString *plaintext;

- (CryptoSquare *)initWithText:(NSString *)plaintext;
- (NSString *)normalizedCipherText;

@end
