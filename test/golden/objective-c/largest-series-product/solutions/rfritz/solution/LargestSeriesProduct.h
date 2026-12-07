#import <Foundation/Foundation.h>

@interface LargestSeriesProduct : NSObject

@property NSString *numberString;

- (LargestSeriesProduct *)initWithNumberString:(NSString *)numberString;
- (NSInteger)largestProduct:(NSInteger)seriesLength;

@end
