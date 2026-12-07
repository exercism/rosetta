//
//  Bob.m
//  bob
//
//  Created by Carl Hill-Popper on 3/21/15.
//  Copyright (c) 2015 Carl Hill-Popper. All rights reserved.
//

#import "Bob.h"

@interface NSString (ContainsCharacterInSet)

- (BOOL)chp_containsCharacterInSet:(NSCharacterSet *)characterSet;

@end

@implementation Bob

- (NSString *)hey:(NSString *)input
{
    if (!input.length || ![input chp_containsCharacterInSet:[[NSCharacterSet whitespaceCharacterSet] invertedSet]]) {
        return @"Fine. Be that way!";
    }
    
    if ([self inputIsShouting:input]) {
        return @"Whoa, chill out!";
    }
    
    unichar lastCharacter = [input characterAtIndex:input.length - 1];
    switch (lastCharacter) {
        case '?':
            return @"Sure.";
        default:
            return @"Whatever.";
    }
}

- (BOOL)inputIsShouting:(NSString *)input
{
    if ([input chp_containsCharacterInSet:[NSCharacterSet lowercaseLetterCharacterSet]]) {
        //any lowercase characters mean no shouting
        return NO;
    }
    
    if (![input chp_containsCharacterInSet:[NSCharacterSet uppercaseLetterCharacterSet]]) {
        //lack of uppercase characters means no shouting
        return NO;
    }
    
    //anything else is shouting (no lowercase, at least one uppercase)
    return YES;
}

@end

@implementation NSString (ContainsCharacterInSet)

- (BOOL)chp_containsCharacterInSet:(NSCharacterSet *)characterSet
{
    NSRange range = [self rangeOfCharacterFromSet:characterSet];
    return range.location != NSNotFound;
}

@end