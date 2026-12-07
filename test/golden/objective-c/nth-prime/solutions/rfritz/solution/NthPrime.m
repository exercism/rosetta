#import "NthPrime.h"

@implementation NthPrime

static bool isprime(int n) {
    for (int i = 2; i <= sqrt(n); i++)
        if (n % i == 0)
            return false;
    return true;
}

+ (int)primeNum:(int)primeNum {
    if (primeNum < 1)
        return 0;
    else if (primeNum == 1)
        return 2;
    else if (primeNum == 2)
        return 3;
    int primeCount = 2;
    int lastPrime = 3;
    while (primeCount < primeNum) {
        int n;
        for (n = lastPrime + 2; !isprime(n); n += 2)
            ;
        lastPrime = n;
        primeCount++;
    }
    return lastPrime;
}

@end
