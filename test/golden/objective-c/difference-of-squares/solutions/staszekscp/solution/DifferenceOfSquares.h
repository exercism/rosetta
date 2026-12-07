#import <Foundation/Foundation.h>

@interface DifferenceOfSquares : NSObject
{
    int maxValue;
}   

-(id)initWithMax:(int)max;
-(int)squareOfSum;
-(int)sumOfSquares;
-(int)differenceOfSquares;

@end
