//
//  NucleotideCount.h
//  playground
//
//  Created by Mariusz Stanisz on 20/12/2023.
//

#import <Foundation/Foundation.h>

typedef NSMutableDictionary<NSString*, NSNumber*> Nucleotides;

@interface NucleotideCount : NSObject

@property (nonatomic, retain) Nucleotides* nucleotides;

- (id)initWithStrand:(NSString*)strand;
- (Nucleotides*)nucleotideCounts;
- (NSNumber*)count:(NSString*)letter;

@end
