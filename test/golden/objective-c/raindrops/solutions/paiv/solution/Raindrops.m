#import "Raindrops.h"

@interface Raindrops ()
@property (strong, nonatomic) NSString* sounds;
@end

@implementation Raindrops
- (instancetype)initWithNumber:(NSInteger)number {
    self = [super init];
    NSString* sounds = @"";
    if (number % 3 == 0) {
        sounds = @"Pling";
    }
    if (number % 5 == 0) {
        sounds = [sounds stringByAppendingString:@"Plang"];
    }
    if (number % 7 == 0) {
        sounds = [sounds stringByAppendingString:@"Plong"];
    }
    if (sounds.length == 0) {
        sounds = [NSString stringWithFormat:@"%ld", number];
    }
    self.sounds = sounds;
    return self;
}
@end
