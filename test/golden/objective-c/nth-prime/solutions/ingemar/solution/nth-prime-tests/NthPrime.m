//
//  NthPrime.m
//  nth-prime-tests
//
//  Created by Ingemar Pertl on 22.07.19.
//  Copyright © 2019 Ingemar Pertl. All rights reserved.
//

#import "NthPrime.h"

@interface NthPrime ()

+ (BOOL)isPrime:(int)number;

@end

@implementation NthPrime

+ (int)primeNum:(int)number {
    NSMutableArray<NSNumber *> *primes = [NSMutableArray new];
    int primeSuggestion = 2;
    while (primes.count < number) {
        if([NthPrime isPrime:primeSuggestion])
            [primes addObject:[NSNumber numberWithInt:primeSuggestion]];
        
        primeSuggestion++;
    }
    
    return [[primes lastObject] intValue];
}

+ (BOOL)isPrime:(int)number {
    int dividersCount = 2; // 1 and the number itself
    
    for (int i = 2; i < number; i++) {
        if(i != number && number % i == 0)
            dividersCount++;
    }
    
    return dividersCount == 2;
}

@end
