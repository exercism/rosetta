@import Foundation;

@interface Raindrops : NSObject

@property (nonatomic, readonly, assign) NSUInteger number;
@property (nonatomic, readonly, strong) NSString *sounds;

- (instancetype)initWithNumber:(NSUInteger)number;

@end
