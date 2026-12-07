//
//  NucleotideCount.m
//  NucleotideCount
//
//  Created by Rob Hudson on 12/31/15.
//  Copyright © 2015 Rob Hudson. All rights reserved.
//

#import "NucleotideCount.h"

@implementation DNA {
    NSString *_strand;
}

- (id)initWithStrand:(NSString *)strand {
    if (self = [super init]) {
        NSCharacterSet *dnaSet = [self validDNASet];
        NSCharacterSet *strandSet = [NSCharacterSet characterSetWithCharactersInString:strand];
            
        if (![dnaSet isSupersetOfSet:strandSet]) {
            @throw [NSException exceptionWithName:@"Invalid characters" reason:@"Not valid DNA nucleotides" userInfo:nil];
        }
        _strand = strand;
    }
    
    return self;
}

- (NSDictionary *)nucleotideCounts {
    NSMutableDictionary *result = [@{ @"A" : @0 , @"C" : @0, @"G" : @0, @"T" : @0 } mutableCopy];
    
    for (int i = 0; i <= _strand.length; i++) {
        NSString *character = [_strand substringWithRange:NSMakeRange(i, 1)];
        NSNumber *count = [result objectForKey:character];
        
        if (count) {
            int countValue = [count intValue];
            [result setObject:[NSNumber numberWithInt:countValue + 1] forKey:character];
        } else {
            return nil;
        }
    }
    
    return result;
}

- (int)count:(NSString *)nucleotide {
    NSCharacterSet *rnaSet = [self validRNASet];
    
    if ([nucleotide rangeOfCharacterFromSet:rnaSet].location == NSNotFound) {
        @throw [NSException exceptionWithName:@"Invalid characters" reason:@"Not valid RNA nucleotides" userInfo:nil];
    }
    
    NSNumber *count = [[self nucleotideCounts] objectForKey:nucleotide];
    
    return [count intValue];
}

- (NSCharacterSet *)validDNASet {
    return [NSCharacterSet characterSetWithCharactersInString:@"ACGT"];
}

- (NSCharacterSet *)validRNASet {
    return [NSCharacterSet characterSetWithCharactersInString:@"ACGTU"];
}


@end