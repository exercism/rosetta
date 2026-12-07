@import Foundation;

@interface DifferenceOfSquares : NSObject

@property (nonatomic, readwrite, assign) NSUInteger max;

- (instancetype)initWithMax:(NSUInteger)max;

- (NSUInteger)sumOfSquares;
- (NSUInteger)squareOfSum;
- (NSUInteger)differenceOfSquares;

@end
