#import "SecretHandshake.h"

@implementation SecretHandshake

- (SecretHandshake *)initWithNumber:(int)number {
    if (!(self = [super init]))
        return nil;
    NSMutableArray *commands = [NSMutableArray array];
    if (number & 0x1)
        [commands addObject:@"wink"];
    if (number & 0x2)
        [commands addObject:@"double blink"];
    if (number & 0x4)
        [commands addObject:@"close your eyes"];
    if (number & 0x8)
        [commands addObject:@"jump"];
    if (commands.count >= 1 && (number & 0x10)) {
        NSMutableArray *revCommands = [NSMutableArray array];
        for (NSObject *obj in [commands reverseObjectEnumerator])
            [revCommands addObject:obj];
        commands = revCommands;
        }
    self.commands = [NSArray arrayWithArray:commands];
    return self;
}

@end
