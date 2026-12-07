//
//  Anagram.m
//  Anagram
//
//  Created by Rob Hudson on 12/30/15.
//  Copyright © 2015 Rob Hudson. All rights reserved.
//

#import "Anagram.h"

@implementation Anagram {
    NSString *_string;
}

- (id)initWithString:(NSString *)string {
    self = [super init];
    
    if (self) {
        _string = [string lowercaseString];
    }
    
    return self;
}

- (NSArray *)match:(NSArray *)words {
    NSMutableArray *result = [[NSMutableArray alloc] init];
    
    NSDictionary *countForString = [self characterCountForWord:_string];
    
    for (NSString *word in words) {
        NSString *lowercaseWord = [word lowercaseString];
        
        if ([lowercaseWord isEqualToString:_string]) {
            continue;
        }
        
        if ([[self characterCountForWord:lowercaseWord] isEqualToDictionary:countForString]) {
            [result addObject:word];
        }
    }
    
    return result;
}

- (NSDictionary *)characterCountForWord:(NSString *)word {
    NSMutableDictionary *characterCounts = [[NSMutableDictionary alloc] init];
    
    for (NSInteger i = 0; i < word.length; i++) {
        unichar character = [word characterAtIndex:i];
        NSNumber *key = [NSNumber numberWithShort:character];
        NSNumber *currentCount = [characterCounts objectForKey:key];
        
        if (currentCount != nil) {
            [characterCounts setObject:@1 forKey:key];
        } else {
            int currentIntValue = [currentCount intValue];
            [characterCounts setObject:[NSNumber numberWithInt:currentIntValue + 1] forKey:key];
        }
    }
    
    return characterCounts;
}

@end