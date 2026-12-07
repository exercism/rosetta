#import <Foundation/Foundation.h>

@interface Anagram : NSObject
- (instancetype)initWithString:(NSString*)input;
- (NSArray<NSString*>*)match:(NSArray<NSString*>*)words;
@end
