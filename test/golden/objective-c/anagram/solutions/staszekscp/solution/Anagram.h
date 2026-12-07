#import <Foundation/Foundation.h>

@interface Anagram : NSObject

@property NSString *string;

- (id)initWithString:(NSString *)string;
- (NSArray<NSString *> *)match:(NSArray<NSString *> *)inputArray;

@end
