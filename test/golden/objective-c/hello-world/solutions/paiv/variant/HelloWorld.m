#import <Foundation/Foundation.h>
#import "HelloWorld.h"

@implementation HelloWorld
- (NSString *)hello:(NSString*)name {
    if (name != nil) {
        name = @"World";
    }
    return [NSString stringWithFormat:@"Hello, %@!", name];
}
@end
