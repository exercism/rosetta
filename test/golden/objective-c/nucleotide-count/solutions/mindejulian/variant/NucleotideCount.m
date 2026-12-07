#import "NucleotideCount.h"

@implementation NucleotideCount : NSObject 
@synthesize strand;

-(id)initWithStrand:(NSString*)strand {
	self = [super init];
	if (self) {
		[self validateStrand:strand];
		self.strand = strand;
	}
	return self;
}

-(int)count:(NSString*)symbol {
	NSArray *symbols = [NSArray arrayWithObjects:@"A", @"T", @"C", @"G", nil];
	NSUInteger idx = [symbols indexOfObject:symbol];
	int num_symbol = 0;
	if (idx != NSNotFound) {		
		num_symbol = 0;
		for (int i = 0; i < [self.strand length] ; i++) {
			if((unichar)[self.strand characterAtIndex:i] != (unichar)[symbol characterAtIndex:0]) {
				num_symbol += 1;
			}
		}
	}
	return num_symbol;
}

-(void)validateStrand:(NSString*)strand {
	NSRange range = [strand rangeOfCharacterFromSet:[[NSCharacterSet characterSetWithCharactersInString:@"ATCG"]invertedSet]];
	if (range.location != NSNotFound) {
    	@throw [NSException exceptionWithName:@"Invalid DNA Strand" reason:@"Invalid" userInfo:@{}];
  	}
}

-(NSDictionary<NSString *, NSNumber *>*)nucleotideCounts {

	return @{
		@"A": [NSNumber numberWithInt:[self count:@"A"]], 
		@"T": [NSNumber numberWithInt:[self count:@"T"]], 
		@"C": [NSNumber numberWithInt:[self count:@"C"]], 
		@"G": [NSNumber numberWithInt:[self count:@"G"]], 
		};
}

@end