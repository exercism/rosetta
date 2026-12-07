#import <Foundation/Foundation.h>

@interface LargestSeriesProduct : NSObject
- (instancetype)initWithNumberString:(NSString*)input;
- (NSInteger)largestProduct:(NSInteger)span;
@end
