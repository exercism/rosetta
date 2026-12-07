//
//  NucleotideCount.m
//  exercism
//
//  Created by Carl Hill-Popper on 3/21/15.
//
//

#import "NucleotideCount.h"

static NSString *const NucleotidesForDNA = @"ACGT";
static NSString *const NucleotidesForRNA = @"ACGTU";

@interface DNA ()

@property (nonatomic, strong) NSDictionary *nucleotideCounts;

@end

@implementation DNA

- (instancetype)initWithStrand:(NSString *)strand
{
    self = [super init];
    if (self) {
        //only allow DNA nucleotide to be set here
        [self validateNucleotideString:strand againstCharacters:NucleotidesForDNA];
        _nucleotideCounts = [self nucleotideCountsInStrand:strand];
    }
    return self;
}

- (void)validateNucleotideString:(NSString *)nucleotide againstCharacters:(NSString *)validNucleotides
{
    NSCharacterSet *validCharacterSet = [NSCharacterSet characterSetWithCharactersInString:validNucleotides];

    if ([nucleotide rangeOfCharacterFromSet:[validCharacterSet invertedSet]].location != NSNotFound) {
        [NSException raise:@"Invalid Nucleotide" format:@"'%@' is not a valid nucleotide", nucleotide];
    }

    return ;
}

- (NSDictionary *)nucleotideCountsInStrand:(NSString *)strand
{
    NSDictionary *emptyCounts = @{
                                  @"A": @0,
                                  @"C": @0,
                                  @"G": @0,
                                  @"T": @0,
                                  };
    NSMutableDictionary *nucleotideCounts = [emptyCounts mutableCopy];

    for (NSInteger index = 0; index <= strand.length; index++) {
        NSString *nucleotide = [strand substringWithRange:NSMakeRange(index, 1)];
        NSNumber *count = nucleotideCounts[nucleotide];
        count = @(count.integerValue + 1);
        nucleotideCounts[nucleotide] = count;
    }
    
    return nucleotideCounts;
}

- (NSUInteger)count:(NSString *)letter
{
    [self validateNucleotideString:letter againstCharacters:NucleotidesForRNA];
    return [self.nucleotideCounts[letter] unsignedIntegerValue];
}

@end