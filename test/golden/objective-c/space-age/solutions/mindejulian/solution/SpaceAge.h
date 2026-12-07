@interface SpaceAge : NSObject {
	long seconds;
	float onEarth;
	float onMercury;
	float onVenus;
	float onMars;
	float onJupiter;
	float onUranus;
	float onNeptune;
	float onSaturn;
}
@property(nonatomic, assign)long seconds;
@property(nonatomic, assign)float onEarth;
@property(nonatomic, assign)float onMercury;
@property(nonatomic, assign)float onVenus;
@property(nonatomic, assign)float onMars;
@property(nonatomic, assign)float onJupiter;
@property(nonatomic, assign)float onUranus;
@property(nonatomic, assign)float onNeptune;
@property(nonatomic, assign)float onSaturn;


-(id)initWithSeconds:(long)sec;

@end