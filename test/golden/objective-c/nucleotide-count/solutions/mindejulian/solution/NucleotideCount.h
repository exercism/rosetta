@interface NucleotideCount : NSObject {
	NSString *strand;
}
@property(nonatomic, strong)NSString *strand;
-(id)initWithStrand:(NSString*)strand;
-(int)count:(NSString*)symbol;
-(NSDictionary<NSString *, NSNumber *>*)nucleotideCounts;
@end