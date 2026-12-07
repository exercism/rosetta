#import "NthPrime.h"

@implementation NthPrime
+ (int)primeNum:(int)nth {
    if (nth < 1) { return 0; }
    NSMutableDictionary* sieve = [NSMutableDictionary dictionary];
    for (int i = 2; ; ++i) {
        NSNumber* p = [sieve objectForKey:@(i)];
        if (p) {
            [sieve removeObjectForKey:@(i)];
            int x = p.intValue + i;
            while ([sieve objectForKey:@(x)]) {
                x += p.intValue;
            }
            [sieve setObject:p forKey:@(x)];
        }
        else {
            if (--nth == 0) {
                return i;
            }
            [sieve setObject:@(i) forKey:@(i*i)];
        }
    }
}
@end
