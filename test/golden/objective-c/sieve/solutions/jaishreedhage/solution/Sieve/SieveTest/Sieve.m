//
//  Sieve.m
//  Sieve
//
//  Created by Jaishree Dhage on 10/12/17.
//  Copyright © 2017 Jaishree Dhage. All rights reserved.
//

#import "Sieve.h"

@implementation Sieve

+(NSArray<NSNumber *> *)primesUpTo:(NSInteger)number{
    
    NSMutableArray *array = [NSMutableArray arrayWithCapacity:number+1];    
    for (NSUInteger i = 0; i < number+1; i++) {
        [array insertObject:[NSNumber numberWithInt:0] atIndex:i];
    }
    for(int i=2;i*i<=number;i++){
        if(array[i]==[NSNumber numberWithInt:0]){
            for(int j = 2*i;j<=number;j+=i){
                array[j] = [NSNumber numberWithInt:1];
            }
        }
    }
    NSMutableArray <NSNumber *> *primes = [[NSMutableArray alloc] init];
    for(int i=2;i<=number;i++)
        if(array[i]==[NSNumber numberWithInt:0])
           [primes addObject:[NSNumber numberWithInt:i]];
    return primes;
}

@end