@interface DifferenceOfSquares : NSObject {
	int max;
}
@property(nonatomic, assign)int max;
-(id)initWithMax:(int)max;
-(int)sumOfSquares;
-(int)squareOfSums;
-(int)differenceOfSquares;
@end