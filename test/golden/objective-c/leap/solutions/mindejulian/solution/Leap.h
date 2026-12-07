@interface Leap : NSObject  {
	BOOL isLeapYear;
}

@property(nonatomic, assign)BOOL isLeapYear;
-(id)initWithCalendarYear:(NSNumber*)year;
-(BOOL)checkForLeapYear:(NSNumber*)year;

@end