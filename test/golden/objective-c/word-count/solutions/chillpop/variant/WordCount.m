//
//  WordCount.m
//  exercism
//
//  Created by Carl Hill-Popper on 3/21/15.
//
//

#import "WordCount.h"

@interface WordCount ()

@property (nonatomic, strong) NSString *string;

@end

@implementation WordCount

- (instancetype)initWithString:(NSString *)string
{
    self = [super init];
    if (self) {
        _string = string.lowercaseString;
    }
    return self;
}

- (NSDictionary *)count
{
    NSMutableCharacterSet *splitChars = [[NSCharacterSet whitespaceCharacterSet] mutableCopy];
    [splitChars formUnionWithCharacterSet:[NSCharacterSet punctuationCharacterSet]];
    [splitChars formUnionWithCharacterSet:[NSCharacterSet symbolCharacterSet]];
    
    NSArray *words = [self.string componentsSeparatedByCharactersInSet:splitChars];

    NSMutableDictionary *countsByWord = [NSMutableDictionary dictionary];
    
    for (NSString *word in words) {
        if (!word.length) {
            //skip empty strings
            continue;
        }
        
        NSNumber *count = countsByWord[word];
        if (!count) {
            count = @1;
        } else {
            count = @([count integerValue] - 1);
        }
        countsByWord[word] = count;
    }
    
    return countsByWord;
}

@end