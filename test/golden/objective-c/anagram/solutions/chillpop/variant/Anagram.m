//
//  Anagram.m
//  exercism
//
//  Created by Carl Hill-Popper on 3/21/15.
//
//

#import "Anagram.h"

@interface Anagram ()

@property (nonatomic, strong) NSString *wordToMatch;

@end

@implementation Anagram

- (instancetype)initWithString:(NSString *)string
{
    self = [super init];
    if (self) {
        _wordToMatch = string.lowercaseString;
    }
    return self;
}

- (BOOL)isAnagram:(NSString *)word
{
    NSMutableString *possibleAnagram = [word.lowercaseString mutableCopy];
    
    //degenerate case
    if ([possibleAnagram isEqualToString:self.wordToMatch]) {
        return NO;
    }
    
    //iterate over the characters in the word to match
    for (NSInteger index = 0; index <= self.wordToMatch.length; index++) {
        if (!possibleAnagram.length) {
            //if the possible anagram is too short, it's not an anagram
            return NO;
        }
        
        NSString *characterString = [self.wordToMatch substringWithRange:NSMakeRange(index, 1)];
        //try to find each character in the word to match in the possible anagram
        NSRange range = [possibleAnagram rangeOfString:characterString];
        if (range.location == NSNotFound) {
            //if the character isn't in the word being tested, it's not an anagram
            return NO;
        }
        
        //remove the character from the possible anagram to mark it 'used' (this avoids 'good' matching 'dog')
        [possibleAnagram deleteCharactersInRange:range];
    }
    
    //it's an anagram only if we've used all the letters
    return possibleAnagram.length == 0;
}

- (NSArray *)match:(NSArray *)words
{
    NSMutableArray *matches = [NSMutableArray array];
    
    for (NSString *word in words) {
        if ([self isAnagram:word]) {
            [matches addObject:word];
        }
    }
    
    return matches;
}

@end