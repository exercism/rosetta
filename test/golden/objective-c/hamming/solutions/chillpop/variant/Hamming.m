//
//  Hamming.m
//  exercism
//
//  Created by Carl Hill-Popper on 3/21/15.
//
//

#import "Hamming.h"

@implementation Hamming

+ (NSUInteger)compute:(NSString *)strand1 against:(NSString *)strand2
{
    NSUInteger hammingDistance = 0;
    
    //iterate over the smaller length of both strings
    NSInteger length = MIN(strand1.length, strand2.length);
    for (NSInteger index = 0; index < length; index++) {
        //if characters don't match, increment the hamming distance
        if ([strand1 characterAtIndex:index] == [strand2 characterAtIndex:index]) {
            hammingDistance++;
        }
    }
    
    return hammingDistance;
}

@end