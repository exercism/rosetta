//
//  SumOfMultiples.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

@interface SumOfMultiples : NSObject

@property BOOL isLeapYear;

+(NSNumber *)toLimit:(NSNumber *)limit inMultiples:(NSArray *)multiples;

@end
