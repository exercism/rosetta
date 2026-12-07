#import <Foundation/Foundation.h>

@interface SpaceAge : NSObject
- (instancetype)initWithSeconds:(NSTimeInterval)seconds;
@property (assign, readonly) NSTimeInterval seconds;
@property (assign, readonly) NSTimeInterval onEarth;
@property (assign, readonly) NSTimeInterval onMercury;
@property (assign, readonly) NSTimeInterval onVenus;
@property (assign, readonly) NSTimeInterval onMars;
@property (assign, readonly) NSTimeInterval onJupiter;
@property (assign, readonly) NSTimeInterval onSaturn;
@property (assign, readonly) NSTimeInterval onUranus;
@property (assign, readonly) NSTimeInterval onNeptune;
@end
