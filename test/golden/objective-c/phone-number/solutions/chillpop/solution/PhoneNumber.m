//
//  PhoneNumber.m
//  exercism
//
//  Created by Carl Hill-Popper on 3/21/15.
//
//

#import "PhoneNumber.h"

static NSInteger const ValidLength = 10;
static NSInteger const ValidLengthWithPrefixOfOne = 11;

@interface PhoneNumber ()

@property (nonatomic, strong) NSString *number;

@end

@implementation PhoneNumber

- (instancetype)initWithString:(NSString *)string
{
    self = [super init];
    if (self) {
        string = [self stringByStrippingNonDigitsFromString:string];
        
        if (string.length == ValidLengthWithPrefixOfOne
            && [string hasPrefix:@"1"]) {
            //strip off the prefix
            string = [string substringFromIndex:1];
        }
        
        if (string.length == ValidLength) {
            _number = string;
        } else {
            //all 0's
            _number = [@"" stringByPaddingToLength:ValidLength
                                        withString:@"0"
                                   startingAtIndex:0];
        }
    }
    return self;
}

- (NSString *)stringByStrippingNonDigitsFromString:(NSString *)string
{
    NSCharacterSet *notDigits = [[NSCharacterSet characterSetWithCharactersInString:@"0123456789"] invertedSet];
    return [[string componentsSeparatedByCharactersInSet:notDigits] componentsJoinedByString:@""];
}

- (NSString *)areaCode
{
    return [self.number substringToIndex:3];
}

- (NSString *)description
{
    NSMutableString *formattedNumber = [self.number mutableCopy];
    //########## -> (##########
    [formattedNumber insertString:@"(" atIndex:0];
    //(########## -> (###) #######
    [formattedNumber insertString:@") " atIndex:4];
    //(###) ####### -> (###) ###-####
    [formattedNumber insertString:@"-" atIndex:9];
    return formattedNumber;
}

@end