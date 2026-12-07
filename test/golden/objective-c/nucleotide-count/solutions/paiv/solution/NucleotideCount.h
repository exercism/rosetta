#import <Foundation/Foundation.h>

@interface NucleotideCount : NSObject
- (instancetype)initWithStrand:(NSString*)strand;
- (NSInteger)count:(NSString*)nucleotide;
- (NSDictionary<NSString*, NSNumber*>*)nucleotideCounts;
@end
