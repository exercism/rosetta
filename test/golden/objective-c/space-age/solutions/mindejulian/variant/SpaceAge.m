#import "SpaceAge.h"
#define EARTH_DAYS ((float) 365.25)
#define MERCURY_DAYS ((float) 0.2408467 * 365.25)
#define VENUS_DAYS ((float) 0.61519726 * 365.25)
#define MARS_DAYS ((float) 1.8808158 * 365.25)
#define JUPITER_DAYS ((float) 11.862615 * 365.25)
#define SATURN_DAYS ((float) 29.447498 * 365.25)
#define URANUS_DAYS ((float) 84.016846 * 365.25)
#define NEPTUNE_DAYS ((float) 164.79132 * 365.25)

@implementation SpaceAge : NSObject 

@synthesize seconds;
@synthesize onEarth;
@synthesize onMercury;
@synthesize onVenus;
@synthesize onMars;
@synthesize onJupiter;
@synthesize onUranus;
@synthesize onNeptune;
@synthesize onSaturn;

-(id)initWithSeconds:(long)sec {
	self = [super self];
	if(self){
		self.seconds = sec;
		[self calculateSpaceAges];
	}
	return self;
}
-(void)calculateSpaceAges {

	self.onEarth 	= [self daysWithYearDuration:EARTH_DAYS];
	self.onMercury 	= [self daysWithYearDuration:MERCURY_DAYS];
	self.onVenus 	= [self daysWithYearDuration:VENUS_DAYS];
	self.onMars 	= [self daysWithYearDuration:MARS_DAYS];
	self.onJupiter 	= [self daysWithYearDuration:JUPITER_DAYS]; 
	self.onUranus 	= [self daysWithYearDuration:URANUS_DAYS];
	self.onNeptune 	= [self daysWithYearDuration:NEPTUNE_DAYS];
	self.onSaturn 	= [self daysWithYearDuration:SATURN_DAYS];

}
-(float)daysWithYearDuration:(float)days {
	return floorf((self.seconds / (days * 24 * 3600)) / 100 + 0.5) / 100;
}

@end