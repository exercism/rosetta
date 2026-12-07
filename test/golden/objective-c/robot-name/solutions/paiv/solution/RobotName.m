#import "RobotName.h"

@interface Robot ()
@property (strong, nonatomic) NSString* name;
@end

@implementation Robot
- (instancetype)init {
    self = [super init];
    [self reset];
    return self;
}
- (void)reset {
    static const char abc[] = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    static const char dec[] = "0123456789";
    int n = arc4random_uniform(26 * 26 * 1000);
    char name[5];
    for (int i = 0; i < 2; ++i, n /= 26) {
        name[i] = abc[n % 26];
    }
    for (int i = 2; i < 5; ++i, n /= 10) {
        name[i] = dec[n % 10];
    }
    self.name = [[NSString alloc] initWithBytes:name length:sizeof(name) encoding:NSUTF8StringEncoding];
}
@end
