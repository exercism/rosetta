#import "SpaceAge.h"

@interface SpaceAge ()
@property (assign) NSTimeInterval seconds;
@property (assign) NSTimeInterval onEarth, onMercury, onVenus, onMars, onJupiter, onSaturn, onUranus, onNeptune;
@end

@implementation SpaceAge
- (instancetype)initWithSeconds:(NSTimeInterval)seconds {
    self = [super init];
    self.seconds = seconds;
    NSTimeInterval base = seconds / 31557600;
    self.onEarth = base;
    self.onMercury = base / 0.2408467;
    self.onVenus = base / 0.61519726;
    self.onMars = base / 1.8808158;
    self.onJupiter = base / 11.862615;
    self.onSaturn = base * 29.447498;
    self.onUranus = base / 84.016846;
    self.onNeptune = base / 164.79132;
    return self;
}
@end
