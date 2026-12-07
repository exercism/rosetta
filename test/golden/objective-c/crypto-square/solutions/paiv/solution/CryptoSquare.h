#import <Foundation/Foundation.h>

@interface CryptoSquare : NSObject
- (instancetype)initWithText:(NSString*)text;
- (NSString*)normalizePlaintext;
- (NSInteger)numberOfColumns;
- (NSArray<NSString*>*)plaintextSegments;
- (NSString*)cipherText;
- (NSString*)normalizedCipherText;
@end
