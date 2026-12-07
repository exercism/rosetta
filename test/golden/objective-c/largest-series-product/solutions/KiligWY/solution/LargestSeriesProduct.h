#import <Foundation/Foundation.h>

@interface LargestSeriesProduct : NSObject

- (instancetype)initWithNumberString:(NSString *)string;
- (long)largestProduct:(NSInteger)product;

@end