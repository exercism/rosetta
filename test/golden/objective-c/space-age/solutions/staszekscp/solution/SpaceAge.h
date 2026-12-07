#import <Foundation/Foundation.h>

@interface SpaceAge : NSObject

@property (nonatomic) double seconds;
@property (nonatomic) double yearOnEarth;
@property (nonatomic) double onMercury;
@property (nonatomic) double onVenus;
@property (nonatomic) double onEarth;
@property (nonatomic) double onMars;
@property (nonatomic) double onJupiter;
@property (nonatomic) double onSaturn;
@property (nonatomic) double onUranus;
@property (nonatomic) double onNeptune;

-(id)initWithSeconds:(double)seconds;

@end