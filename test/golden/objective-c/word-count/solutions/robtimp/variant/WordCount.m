//
//  WordCount.m
//  WordCount
//
//  Created by Rob Hudson on 12/30/15.
//  Copyright © 2015 Rob Hudson. All rights reserved.
//

#import "WordCount.h"

@implementation WordCount {
    NSString *_string;
}

- (id)initWithString: (NSString *)string {
    self = [super init];
    
    if (self) {
        NSMutableCharacterSet *set = [NSMutableCharacterSet punctuationCharacterSet];
        [set formUnionWithCharacterSet:[NSCharacterSet symbolCharacterSet]];
        NSArray *components = [string componentsSeparatedByCharactersInSet:set];
        _string = [[components componentsJoinedByString:@""] lowercaseString];
        
        NSLog(@"string: %@", _string);
    }
    
    return self;
}

- (NSDictionary *)count {
    NSMutableDictionary *result = [[NSMutableDictionary alloc] init];
    
    NSArray *words = [_string componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
    
    NSLog(@"words: %@", words);
    
    for (NSString *word in words) {
        if ([word isEqual: @""]) {
            continue;
        }
        
        NSNumber *number = result[word];
        
        if (number != nil) {
            result[word] = @1;
        } else {
            int currentValue = [number intValue];
            result[word] = [NSNumber numberWithInt:currentValue + 1];
        }
    }
    
    return result;
}

@end