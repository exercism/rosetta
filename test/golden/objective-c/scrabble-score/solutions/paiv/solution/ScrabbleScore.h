#import <Foundation/Foundation.h>

@interface ScrabbleScore : NSObject
+ (NSInteger)score:(NSString*)word;
- (instancetype)initWithWord:(NSString*)word;
@property (assign, nonatomic, readonly) NSInteger score;
@end
