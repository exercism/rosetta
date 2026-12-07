#import <Foundation/Foundation.h>

@interface SecretHandshake : NSObject
- (instancetype)initWithNumber:(NSInteger)number;
@property (strong, nonatomic, readonly) NSArray<NSString*>* commands;
@end
