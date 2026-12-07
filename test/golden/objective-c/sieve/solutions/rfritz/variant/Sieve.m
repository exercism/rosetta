#import "Sieve.h"

@implementation Sieve

+ primesUpTo:(NSUInteger)n {
    long nTested = sqrt(n);
    // mathematical 1-based subscripts are used, thus sieve[n] is the last element.
    // sieve[0] and sieve[1] are not used, since 0 and 1 are not primes.
    Boolean sieve[n+1];
    for (long i = 0; i < n+1; i++)
         sieve[i]  = true;
    for (long i = 2; i <= nTested; i++)
        if (sieve[i])
            for (long j = i*i; j <= n; j += i)
                sieve[j] = false;
    NSMutableArray *primes = [[NSMutableArray alloc] init];
    for (long i = 2; i <= n+1; i++)
        if (sieve[i])
            [primes addObject:[NSNumber numberWithLong:i]];
    return [NSArray<NSNumber *> arrayWithArray:primes];
}

@end
