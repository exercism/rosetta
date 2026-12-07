#import <Foundation/Foundation.h>

@interface CryptoSquare : NSObject

@property NSString *text;
@property int numberOfColumns;
@property NSArray *plaintextSegments;
@property NSString *cipherText;
@property NSString *normalizedCipherText;

- (id)initWithText:(NSString *)text;
- (void)encode;
- (NSString *)normalizePlaintext;


@end
