#import "SecretHandshake.h"

@interface SecretHandshake ()
@property (strong, nonatomic) NSArray<NSString*>* commands;
@end

@implementation SecretHandshake
- (instancetype)initWithNumber:(NSInteger)number {
    self = [super init];
    NSMutableArray* commands = [NSMutableArray array];
    if (number & 0x01) { [commands addObject:@"wink"]; }
    if (number & 0x02) { [commands addObject:@"double blink"]; }
    if (number & 0x04) { [commands addObject:@"close your eyes"]; }
    if (number & 0x08) { [commands addObject:@"jump"]; }
    self.commands = commands;
    if (number & 0x10) {
        self.commands = commands.reverseObjectEnumerator.allObjects;
    }
    return self;
}
@end
