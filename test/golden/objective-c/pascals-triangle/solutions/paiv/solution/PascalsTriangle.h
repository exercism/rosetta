#import <Foundation/Foundation.h>

@interface PascalsTriangle : NSObject
- (instancetype)initWithNumberOfRows:(NSInteger)rows;
@property (strong, nonatomic, readonly) NSArray<NSArray<NSNumber*>*>* rows;
@end
