#import <Foundation/Foundation.h>

@interface LargestSeriesProduct : NSObject

@property NSString *numberString;

- (id)initWithNumberString:(NSString *)string;
- (long)largestProduct:(int)product;

@end
