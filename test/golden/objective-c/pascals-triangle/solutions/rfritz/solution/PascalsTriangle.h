#import <Foundation/Foundation.h>

@interface PascalsTriangle : NSObject

@property NSMutableArray<NSMutableArray<NSNumber *> *> *triangle;

- (PascalsTriangle *)initWithNumberOfRows:(int)nRows;
- (NSArray<NSArray<NSNumber *> *> *)rows;

@end
